# Inter_PAO_tests
Здесь решения для тестового задания

### Для решения №3
Для создания таблицы использовался следующий запрос  
UPDATE TABLE TBL_SESSIONS (
    session_id VARCHAR(255) NOT_NULL,
    created_ts VARCHAR(255) NOT NULL,
    ended_ts VARCHAR(255) NOT NULL,
    from_addr VARCHAR(255) NOT NULL,
    status VARCHAR(255) NOT NULL
);  
Пример инсертов в задании показал что везде должны быть строки, id без PK для возможности добавить идентичные строки
