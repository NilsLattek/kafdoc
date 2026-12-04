FROM mcr.microsoft.com/dotnet/sdk:11.0 AS build
WORKDIR /build

COPY . .
WORKDIR /build/src/Kafdoc.Web
RUN dotnet publish -c release -o /app

# final stage/image
FROM mcr.microsoft.com/dotnet/aspnet:11.0
WORKDIR /app
COPY --from=build /app ./
ENTRYPOINT ["dotnet", "Kafdoc.Web.dll"]