class CreateNucges < ActiveRecord::Migration[8.1]
  def change
    create_table :nucges do |t|
      t.string :projeto
      t.string :setor
      t.string :atividade
      t.string :status
      t.date :data_inicio
      t.date :data_prazo
      t.string :objetivo
      t.string :observacao
      t.string :colaboradores
      t.integer :quantidade_colaboradores

      t.timestamps
    end
  end
end
