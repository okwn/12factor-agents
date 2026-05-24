/**
 * 12factor-agents core module
 * TypeScript implementation
 */

export interface AgentConfig {
  name: string;
  model: string;
  debug: boolean;
}

export class AgentCore {
  constructor(private config: AgentConfig) {}

  getConfig(): AgentConfig {
    return { ...this.config };
  }

  toString(): string {
    return `AgentCore(${this.config.name}, ${this.config.model})`;
  }
}

export default AgentCore;