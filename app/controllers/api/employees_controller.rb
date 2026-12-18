module Api
  class EmployeesController < BaseController

    def create_resource(_type, _id, data)
      employee = Employee.new(data)

      if employee.save
        employee
      else
        raise BadRequestError,
              "Failed to add a new employee - #{employee.errors.full_messages.join(', ')}"
      end
    end

  end
end
