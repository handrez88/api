Feature: Prueba API petstore

  Scenario: Probar API mascotas
      * def mascota =
        """
        {
          "id": 2150,
          "category": {
            "id": 10,
            "name": "Perro"
          },
          "name": "Firulais",
          "photoUrls": [
            "https://i.pinimg.com/736x/37/7f/65/377f65aca743f39fd0c573b96e7ed417.jpg"
          ],
          "tags": [
            {
              "id": 100,
              "name": "Perro"
            }
          ],
          "status": "available"
        }
        """

      Given url 'https://petstore.swagger.io/v2/pet'
      And request mascota
      When method post
      Then status 200

      * def id = response.id
      * print 'created id is: ', id

      # Ahora probar obtener la mascota creada
      Given url `https://petstore.swagger.io/v2/pet/${id}`
      When method get
      Then status 200
      And match response.name == 'Firulais'

      # Actualizar la mascota
      Given url `https://petstore.swagger.io/v2/pet/${id}`
      And form field name = 'Astro'
      And form field status = 'sold'
      When method post
      Then status 200

      # Consultar por estatus
      Given url 'https://petstore.swagger.io/v2/pet/findByStatus'
      And param status = 'sold'
      When method get
      Then status 200
      And match response[*].name contains 'Astro'