{# {% macro tag(col)%}

    {% if col < 100 %}
        'low'
    {% elif col < 200 %}    
        'medium'
    {% else %}
        'high'
    {% endif %}    

{% endmacro %} #}


{% macro tag(col1) %}

    case
        when {{ col1 }} < 100 then 'low'
        when {{ col1 }} < 200 then 'medium'
        else 'high'
    end

{% endmacro %}