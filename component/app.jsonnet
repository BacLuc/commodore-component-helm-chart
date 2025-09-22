local kap = import 'lib/kapitan.libjsonnet';
local inv = kap.inventory();
local params = inv.parameters.helm_chart;
local argocd = import 'lib/argocd.libjsonnet';

local chart = params.charts.chart1;

local instance = inv.parameters._instance;
local app = argocd.App(instance, params.namespace, secrets=true, base='helm-chart');

local appPath =
  local project = std.get(std.get(app, 'spec', {}), 'project', 'syn');
  if project == 'syn' then 'apps' else 'apps-%s' % project;

{
  ['%s/helm-chart' % appPath]: app,
}
