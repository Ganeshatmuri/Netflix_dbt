{% macro no_nulls(model) %}

select *
from {{ model }}
where
    {% for col in dbt_utils.get_filtered_columns_in_relation(model) %}
        {{ col }} is null
        {% if not loop.last %} or {% endif %}
    {% endfor %}

{% endmacro %}