RSpec.describe "HPC Queues API" do
  describe "GET /api/hpc_queues" do
    it "lists all hpc_queues with an appropriate role" do
      hpc_queue = FactoryBot.create(:hpc_queue)
      api_basic_authorize collection_action_identifier(:hpc_queues, :read, :get)

      get(api_hpc_queues_url)

      expected = {
        "count"     => 1,
        "subcount"  => 1,
        "name"      => "hpc_queues",
        "resources" => [
          hash_including("href" => api_hpc_queue_url(nil, hpc_queue))
        ]
      }
      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(expected)
    end

    it "forbids access to hpc_queues without an appropriate role" do
      api_basic_authorize

      get(api_hpc_queues_url)

      expect(response).to have_http_status(:forbidden)
    end
  end

  describe "GET /api/hpc_queues/:id" do
    it "shows a hpc_queue with an appropriate role" do
      hpc_queue = FactoryBot.create(:hpc_queue)
      api_basic_authorize action_identifier(:hpc_queues, :read, :resource_actions, :get)

      get(api_hpc_queue_url(nil, hpc_queue))

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "href" => api_hpc_queue_url(nil, hpc_queue),
        "id"   => hpc_queue.id.to_s,
        "name" => hpc_queue.name
      )
    end

    it "forbids access to a hpc_queue without an appropriate role" do
      hpc_queue = FactoryBot.create(:hpc_queue)
      api_basic_authorize

      get(api_hpc_queue_url(nil, hpc_queue))

      expect(response).to have_http_status(:forbidden)
    end
  end
end
