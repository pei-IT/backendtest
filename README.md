# MyOffice ACPD Backend Test

## 技術規格
- **Framework**: .NET Core 8 (LTS)
- **Database**: SQL Server (`Myoffice_ACPD`)
- **ORM**: Entity Framework Core
- **API Documentation**: Swagger (OpenAPI)

## 專案結構
- `BackendTest/`: Web API 專案原始碼
- `TSQLScript/`: 資料庫建置腳本與測試資料

## 如何執行
1. **建立資料庫**:
   - 執行 `TSQLScript/TSQL_Myoffice_ACPD.sql` 建立資料庫及資料表。
   - (選用) 執行其他 `.sql` 腳本建立 Log 表及預存程序。
2. **設定連線字串**:
   - 修改 `BackendTest/appsettings.json` 中的 `DefaultConnection` 以符合您的 SQL Server 環境。
3. **啟動專案**:
   - 在 Visual Studio 2022 中開啟專案，按下 `F5` 執行。
   - 或是使用命令列：`dotnet run --project BackendTest`
4. **測試 API**:
   - 啟動後會自動開啟 Swagger 介面 (http://localhost:{port}/index.html)。
   - 您可以直接在 Swagger UI 進行 CRUD 操作測試。

## API 設計
- `GET    /api/myofficeacpd`          : 查詢所有資料
- `GET    /api/myofficeacpd/{id}`     : 查詢單筆資料
- `POST   /api/myofficeacpd`          : 新增資料
- `PUT    /api/myofficeacpd/{id}`     : 更新資料
- `DELETE /api/myofficeacpd/{id}`     : 刪除資料

## 注意事項
- 依據考題要求，Swagger 介面已設為根路徑，且包含測試用 JSON 資料。
- 所有回傳值均符合 RESTful 規範之 HTTP Status Code。
