FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY travello/travello.csproj travello/
RUN dotnet restore travello/travello.csproj 
# คือคำสั่งใน .NET CLI เพื่อดาวน์โหลดและกู้คืนแพ็กเกจ NuGet รวมถึง dependencies ที่ระบุไว้ในไฟล์โปรเจ็กต์ .csproj 
#มาเก็บไว้ในเครื่องเพื่อให้โปรเจ็กต์พร้อมคอมไพล์และทำงานได้
COPY . .
RUN dotnet publish travello/travello.csproj -c Release -o /app/publish



FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
EXPOSE 8080
COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:8080
ENV ASPNETCORE_ENVIRONMENT=Production
ENTRYPOINT ["dotnet", "travello.dll"]