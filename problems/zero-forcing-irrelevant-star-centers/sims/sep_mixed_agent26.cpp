#define main identical_checker_main
#include "sep_growth_agent26.cpp"
#undef main
#include <fstream>
int main(int argc,char**argv){for(int n=0;n<64;n++){C[n][0]=C[n][n]=1;for(int j=1;j<n;j++)C[n][j]=C[n-1][j-1]+C[n-1][j];}
 ifstream in(argc>1?argv[1]:"profile_cases.txt");assert(in);int k,h1,h2,z1,z2,l,u,v;U p1,p2,tests=0,orbits=0;mt19937_64 rng(261391);
 while(in>>k>>h1>>h2>>p1>>p2>>z1>>z2>>l){vector<pair<int,int>> e1,e2;while(l--){in>>u>>v;e1.push_back({u,v});}in>>l;while(l--){in>>u>>v;e2.push_back({u,v});}
 for(int sw=0;sw<2;sw++){if(sw){swap(h1,h2);swap(p1,p2);swap(z1,z2);swap(e1,e2);}
  for(int extra=0;extra<=1;extra++){Type base{k,h1,extra,p1,{},e1};if(extra)for(int b=0;b<k;b++)if(rng()&1)base.fixed.push_back({b,k});
   Type other{k,h2,0,p2,{},e2};auto[c,d,z]=local_stats(other);assert(z==z2);Type mix=base;int offset=k+extra;mix.e+=h2;
   for(auto [u,v]:e2)mix.fixed.push_back({offset+u,offset+v});for(int b=0;b<k;b++)for(int u=0;u<h2;u++)if(p2>>(b*h2+u)&1)mix.fixed.push_back({b,offset+u});
   int m=cap(k);auto a=evaluate(base,m,true),b=evaluate(mix,m,true);assert(b.z-a.z==z2);assert(b.f>=a.f+c+U(m)*d);orbits+=a.orbits+b.orbits;tests++;
   int mz=2*k;auto az=evaluate(base,mz,false),bz=evaluate(mix,mz,false);assert(bz.z-az.z==z2);orbits+=az.orbits+bz.orbits;tests++;
  }
 }
 }
 cout<<"PASS mixed_profile_tests="<<tests<<" orbit_representatives="<<orbits<<"\n";
}
