RSpec.describe "HPC Jobs API" do
  describe "GET /api/hpc_jobs" do
    it "lists all hpc_jobs with an appropriate role" do
      hpc_job = FactoryBot.create(:hpc_job)
      api_basic_authorize collection_action_identifier(:hpc_jobs, :read, :get)

      get(api_hpc_jobs_url)

      expected = {
        "count"     => 1,
        "subcount"  => 1,
        "name"      => "hpc_jobs",
        "resources" => [
          hash_including("href" => api_hpc_job_url(nil, hpc_job))
        ]
      }
      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(expected)
    end

    it "forbids access to hpc_jobs without an appropriate role" do
      api_basic_authorize

      get(api_hpc_jobs_url)

      expect(response).to have_http_status(:forbidden)
    end
  end

  describe "GET /api/hpc_jobs/:id" do
    it "shows a hpc_job with an appropriate role" do
      hpc_job = FactoryBot.create(:hpc_job)
      api_basic_authorize action_identifier(:hpc_jobs, :read, :resource_actions, :get)

      get(api_hpc_job_url(nil, hpc_job))

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "href" => api_hpc_job_url(nil, hpc_job),
        "id"   => hpc_job.id.to_s,
        "name" => hpc_job.name
      )
    end

    it "forbids access to a hpc_job without an appropriate role" do
      hpc_job = FactoryBot.create(:hpc_job)
      api_basic_authorize

      get(api_hpc_job_url(nil, hpc_job))

      expect(response).to have_http_status(:forbidden)
    end
  end
end
