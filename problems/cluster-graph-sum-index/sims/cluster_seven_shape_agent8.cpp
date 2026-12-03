// Exact single-clique gap-pattern classification; reuses pinned Agent12 enumerator.
#define main cluster_four_main
#include "cluster_four_exact_agent12.cpp"
#undef main
int main(){
 T=7;S=13;stats.resize(T+1);enumerate(2,{},{{1}});
 map<int,map<int,long long>> byU;map<int,long long> maxspan;
 for(auto&p:finals){int u=p.P.size(),d=T-1-p.R.size();byU[u][d]++;
  if(d==1){V z=ray(p.R,T-1);if(z[0]<0)for(auto&x:z)x=-x;I g=0,sum=0;
   for(I x:z){if(x<=0)throw runtime_error("bad gap");g=gcd(g,x);sum=ck((W)sum+x);}
   maxspan[u]=max(maxspan[u],sum/g);
  }else{auto K=kernel(p.R,T-1);cout<<"DIMENSION "<<d<<" u="<<u<<" gaps=";for(auto&r:K){cout<<"[";for(auto v:r)cout<<v<<",";cout<<"]";}cout<<"\n";}
 }
 cout<<"MERGE CALLS "<<calls<<" finals "<<finals.size()<<"\n";
 for(auto[u,m]:byU){cout<<"u="<<u<<" maxspan="<<maxspan[u];for(auto[d,n]:m)cout<<" d"<<d<<"="<<n;cout<<"\n";}
}
