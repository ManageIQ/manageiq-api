RSpec.describe "HPC Nodes API" do
  describe "GET /api/hpc_nodes" do
    it "lists all hpc_nodes with an appropriate role" do
      hpc_node = FactoryBot.create(:hpc_node)
      api_basic_authorize collection_action_identifier(:hpc_nodes, :read, :get)

      get(api_hpc_nodes_url)

      expected = {
        "count"     => 1,
        "subcount"  => 1,
        "name"      => "hpc_nodes",
        "resources" => [
          hash_including("href" => api_hpc_node_url(nil, hpc_node))
        ]
      }
      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(expected)
    end

    it "forbids access to hpc_nodes without an appropriate role" do
      api_basic_authorize

      get(api_hpc_nodes_url)

      expect(response).to have_http_status(:forbidden)
    end
  end

  describe "GET /api/hpc_nodes/:id" do
    it "shows a hpc_node with an appropriate role" do
      hpc_node = FactoryBot.create(:hpc_node)
      api_basic_authorize action_identifier(:hpc_nodes, :read, :resource_actions, :get)

      get(api_hpc_node_url(nil, hpc_node))

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "href" => api_hpc_node_url(nil, hpc_node),
        "id"   => hpc_node.id.to_s,
        "name" => hpc_node.name
      )
    end

    it "forbids access to a hpc_node without an appropriate role" do
      hpc_node = FactoryBot.create(:hpc_node)
      api_basic_authorize

      get(api_hpc_node_url(nil, hpc_node))

      expect(response).to have_http_status(:forbidden)
    end
  end
end
