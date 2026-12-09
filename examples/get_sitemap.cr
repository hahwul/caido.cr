require "../src/client/utils"
require "../src/client/graphql"

client = CaidoClient.new "http://localhost:8080/graphql"
response = client.query "query GetProject{
	requests {
		nodes {
    	method
    	host
      path
      query
    }
  }
}"

puts response
