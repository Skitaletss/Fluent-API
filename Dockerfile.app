
FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /app

COPY "Fluent API/Fluent API.csproj" "Fluent API/"
RUN dotnet restore "Fluent API/Fluent API.csproj"

COPY "Fluent API/" "Fluent API/"
WORKDIR "/app/Fluent API"
RUN dotnet build "Fluent API.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "Fluent API.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/runtime:7.0 AS final
WORKDIR /app

COPY --from=publish /app/publish .

ENTRYPOINT ["dotnet", "Fluent API.dll"]
