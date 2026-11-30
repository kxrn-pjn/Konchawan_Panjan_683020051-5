select
    id      as suppliers_id
    company as suppliers_company
    state_province,
    country_region
from {{source('raw', 'suppliers')
        }
}