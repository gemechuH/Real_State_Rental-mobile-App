import 'package:flutter/material.dart';
import 'package:havenhome/models/property.dart';
import 'package:havenhome/models/search_filter.dart';
import 'package:havenhome/services/property_service.dart';
import 'package:havenhome/widgets/property_card.dart';
import 'package:havenhome/widgets/search_bar_widget.dart';
import 'package:havenhome/screens/property_details_screen.dart';

class SearchScreen extends StatefulWidget {
  final String? initialQuery;
  final PropertyStatus? initialStatus;
  
  const SearchScreen({
    super.key,
    this.initialQuery,
    this.initialStatus,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Property> searchResults = [];
  SearchFilter currentFilter = SearchFilter();
  bool isLoading = false;
  bool hasSearched = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null || widget.initialStatus != null) {
      currentFilter = SearchFilter(
        query: widget.initialQuery,
        status: widget.initialStatus,
      );
      _performSearch();
    }
  }

  Future<void> _performSearch() async {
    setState(() {
      isLoading = true;
      hasSearched = true;
    });

    try {
      final results = await PropertyService.searchProperties(currentFilter);
      if (mounted) {
        setState(() {
          searchResults = results;
          isLoading = false;
        });
      }
    } catch (e) {
      print('Search error: $e');
      if (mounted) {
        setState(() {
          searchResults = [];
          isLoading = false;
        });
      }
    }
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => FilterBottomSheet(
        initialFilter: currentFilter,
        onApply: (filter) {
          setState(() {
            currentFilter = filter;
          });
          _performSearch();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Search Properties'),
        backgroundColor: theme.appBarTheme.backgroundColor,
        foregroundColor: theme.appBarTheme.foregroundColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          SearchBarWidget(
            initialQuery: widget.initialQuery,
            hintText: 'Search by location, type, price...',
            onChanged: (query) {
              setState(() {
                currentFilter = currentFilter.copyWith(query: query);
              });
            },
            onSubmitted: (query) {
              setState(() {
                currentFilter = currentFilter.copyWith(query: query);
              });
              _performSearch();
            },
            onFilterTap: _showFilterDialog,
          ),
          if (_hasActiveFilters()) _buildActiveFilters(),
          const SizedBox(height: 8),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : hasSearched
                    ? searchResults.isEmpty
                        ? _buildEmptyState()
                        : _buildSearchResults()
                    : _buildInitialState(),
          ),
        ],
      ),
    );
  }

  bool _hasActiveFilters() {
    return !currentFilter.isEmpty;
  }

  Widget _buildActiveFilters() {
    final theme = Theme.of(context);
    final filters = <Widget>[];

    if (currentFilter.type != null) {
      filters.add(_buildFilterChip('Type: ${currentFilter.type!.name}', () {
        setState(() {
          currentFilter = currentFilter.copyWith(type: null);
        });
        _performSearch();
      }));
    }

    if (currentFilter.status != null) {
      filters.add(_buildFilterChip('Status: ${currentFilter.status!.name}', () {
        setState(() {
          currentFilter = currentFilter.copyWith(status: null);
        });
        _performSearch();
      }));
    }

    if (currentFilter.minPrice != null || currentFilter.maxPrice != null) {
      final priceText = 'Price: \$${currentFilter.minPrice?.toInt() ?? 0} - \$${currentFilter.maxPrice?.toInt() ?? '∞'}';
      filters.add(_buildFilterChip(priceText, () {
        setState(() {
          currentFilter = currentFilter.copyWith(minPrice: null, maxPrice: null);
        });
        _performSearch();
      }));
    }

    if (filters.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 48,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...filters,
          const SizedBox(width: 8),
          FilterChip(
            label: const Text('Clear All'),
            onSelected: (_) {
              setState(() {
                currentFilter = SearchFilter();
                searchResults = [];
                hasSearched = false;
              });
            },
            backgroundColor: theme.colorScheme.errorContainer,
            labelStyle: TextStyle(color: theme.colorScheme.onErrorContainer),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, VoidCallback onRemove) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        onSelected: (_) => onRemove(),
        backgroundColor: theme.colorScheme.primaryContainer,
        labelStyle: TextStyle(color: theme.colorScheme.onPrimaryContainer),
        deleteIcon: const Icon(Icons.close, size: 16),
        onDeleted: onRemove,
      ),
    );
  }

  Widget _buildInitialState() {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 64,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'Start your property search',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Use the search bar or filters to find your perfect home',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.home_outlined,
              size: 64,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No properties found',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search criteria or filters',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _showFilterDialog,
              icon: const Icon(Icons.tune),
              label: const Text('Adjust Filters'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      itemCount: searchResults.length,
      padding: const EdgeInsets.only(bottom: 16),
      itemBuilder: (context, index) {
        final property = searchResults[index];
        return PropertyCard(
          property: property,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PropertyDetailsScreen(property: property),
            ),
          ),
        );
      },
    );
  }
}

class FilterBottomSheet extends StatefulWidget {
  final SearchFilter initialFilter;
  final ValueChanged<SearchFilter> onApply;

  const FilterBottomSheet({
    super.key,
    required this.initialFilter,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late SearchFilter filter;
  RangeValues priceRange = const RangeValues(500, 5000);
  RangeValues bedroomRange = const RangeValues(1, 5);

  @override
  void initState() {
    super.initState();
    filter = widget.initialFilter;
    
    priceRange = RangeValues(
      filter.minPrice ?? 500,
      filter.maxPrice ?? 5000,
    );
    
    bedroomRange = RangeValues(
      (filter.minBedrooms ?? 1).toDouble(),
      (filter.maxBedrooms ?? 5).toDouble(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) => Container(
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filter Properties',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        filter = SearchFilter();
                        priceRange = const RangeValues(500, 5000);
                        bedroomRange = const RangeValues(1, 5);
                      });
                    },
                    child: const Text('Clear'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  _buildPropertyTypeFilter(),
                  const SizedBox(height: 24),
                  _buildPropertyStatusFilter(),
                  const SizedBox(height: 24),
                  _buildPriceRangeFilter(),
                  const SizedBox(height: 24),
                  _buildBedroomRangeFilter(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final updatedFilter = filter.copyWith(
                          minPrice: priceRange.start,
                          maxPrice: priceRange.end,
                          minBedrooms: bedroomRange.start.toInt(),
                          maxBedrooms: bedroomRange.end.toInt(),
                        );
                        widget.onApply(updatedFilter);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                      ),
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyTypeFilter() {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Property Type',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: PropertyType.values.map(
            (type) => FilterChip(
              label: Text(type.name),
              selected: filter.type == type,
              onSelected: (selected) {
                setState(() {
                  filter = filter.copyWith(type: selected ? type : null);
                });
              },
            ),
          ).toList(),
        ),
      ],
    );
  }

  Widget _buildPropertyStatusFilter() {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Listing Type',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: PropertyStatus.values.map(
            (status) => FilterChip(
              label: Text(status == PropertyStatus.forRent 
                ? 'For Rent' 
                : status == PropertyStatus.forSale 
                  ? 'For Sale' 
                  : 'Both'),
              selected: filter.status == status,
              onSelected: (selected) {
                setState(() {
                  filter = filter.copyWith(status: selected ? status : null);
                });
              },
            ),
          ).toList(),
        ),
      ],
    );
  }

  Widget _buildPriceRangeFilter() {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price Range (\$${priceRange.start.toInt()} - \$${priceRange.end.toInt()})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        RangeSlider(
          values: priceRange,
          min: 0,
          max: 10000,
          divisions: 20,
          labels: RangeLabels(
            '\$${priceRange.start.toInt()}',
            '\$${priceRange.end.toInt()}',
          ),
          onChanged: (values) {
            setState(() {
              priceRange = values;
            });
          },
        ),
      ],
    );
  }

  Widget _buildBedroomRangeFilter() {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bedrooms (${bedroomRange.start.toInt()} - ${bedroomRange.end.toInt()})',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        RangeSlider(
          values: bedroomRange,
          min: 1,
          max: 6,
          divisions: 5,
          labels: RangeLabels(
            '${bedroomRange.start.toInt()}',
            '${bedroomRange.end.toInt()}',
          ),
          onChanged: (values) {
            setState(() {
              bedroomRange = values;
            });
          },
        ),
      ],
    );
  }
}