import { expect, test } from 'vitest'
import { render, screen } from '@testing-library/react'
import Home from '../app/page'

test('home page shows the greeting', () => {
  render(<Home />)
  expect(screen.getByText('Hello World!')).toBeDefined()
})