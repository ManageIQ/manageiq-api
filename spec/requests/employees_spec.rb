RSpec.describe "employees API", :type => :request do
  it "can list all the employees" do
    employee_1 = Employee.create!(
      :employee_id => "EMP001",
      :name        => "Arun",
      :role        => "Developer",
      :email       => "arun@example.com"
    )

    employee_2 = Employee.create!(
      :employee_id => "EMP002",
      :name        => "Kumar",
      :role        => "Tester",
      :email       => "kumar@example.com"
    )

    api_basic_authorize collection_action_identifier(:employees, :read, :get)

    get api_employees_url

    expect_result_resources_to_include_hrefs(
      "resources",
      [employee_1, employee_2].map { |employee| api_employee_url(nil, employee) }
    )

    expect(response).to have_http_status(:ok)
  end

  it "can create an employee" do
    api_basic_authorize collection_action_identifier(:employees, :create)

    expect do
      post api_employees_url, :params => {
        :employee_id => "EMP003",
        :name        => "Priya",
        :role        => "Cloud Engineer",
        :email       => "priya@example.com"
      }
    end.to change(Employee, :count).by(1)

    expect(response).to have_http_status(:ok)
  end

  it "can read an employee" do
    employee = Employee.create!(
      :employee_id => "EMP004",
      :name        => "Divya",
      :role        => "QA Engineer",
      :email       => "divya@example.com"
    )

    api_basic_authorize action_identifier(:employees, :read, :resource_actions, :get)

    get api_employee_url(nil, employee)

    expect_result_to_match_hash(
      response.parsed_body,
      "employee_id" => employee.employee_id,
      "name"        => employee.name,
      "role"        => employee.role,
      "email"       => employee.email,
      "id"          => employee.id.to_s
    )

    expect(response).to have_http_status(:ok)
  end

  it "can update an employee" do
    employee = Employee.create!(
      :employee_id => "EMP005",
      :name        => "Rahul",
      :role        => "Developer",
      :email       => "rahul@example.com"
    )

    api_basic_authorize action_identifier(:employees, :edit)

    expect do
      post api_employee_url(nil, employee),
           :params => gen_request(
             :edit,
             :name => "Rahul Kumar",
             :role => "Senior Developer"
           )
    end.to change { employee.reload.name }.to("Rahul Kumar")

    expect(employee.role).to eq("Senior Developer")
    expect(response).to have_http_status(:ok)
  end

  it "can delete an employee" do
    employee = Employee.create!(
      :employee_id => "EMP006",
      :name        => "Karthik",
      :role        => "Tester",
      :email       => "karthik@example.com"
    )

    api_basic_authorize action_identifier(:employees, :delete)

    expect do
      delete api_employee_url(nil, employee)
    end.to change(Employee, :count).by(-1)

    expect(response).to have_http_status(:no_content)
  end
end
