require "../src/client/utils"
require "../src/client/graphql"
require "../src/client/queries"
require "../src/client/mutations"

client = CaidoClient.new "http://localhost:8080/graphql"

puts "=== Caido Library - Enhanced Examples ==="
puts

puts "1. Getting requests using helper method:"
query = CaidoQueries::Requests.all(first: 10)
response = client.query query
puts response
puts

puts "2. Getting sitemap root entries:"
query = CaidoQueries::Sitemap.root_entries
response = client.query query
puts response
puts

puts "3. Getting intercept status:"
query = CaidoQueries::Intercept.status
response = client.query query
puts response
puts

puts "4. Getting current project:"
query = CaidoQueries::Projects.current
response = client.query query
puts response
puts

puts "5. Getting all scopes:"
query = CaidoQueries::Scopes.all
response = client.query query
puts response
puts

puts "6. Getting findings:"
query = CaidoQueries::Findings.all(first: 5)
response = client.query query
puts response
puts

puts "7. Getting viewer information:"
query = CaidoQueries::Viewer.info
response = client.query query
puts response
puts

puts "8. Getting runtime information:"
query = CaidoQueries::Runtime.info
response = client.query query
puts response
puts

puts "10. Getting workflows:"
query = CaidoQueries::Workflows.all
response = client.query query
puts response
puts

puts "=== Examples Complete ==="
