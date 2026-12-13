// Agent18, issue #4282. Emit EVERY near-critical common-hull shape
// surviving the earlier sound (cutoff-retaining) geometric relaxation.
// Compile in extracted A97 source directory: g++ -O3 -std=c++17 signedhull18.cpp
#define main hullps_old_main
#include "hullPS.cpp"
#undef main
int main(){
  using Key=array<int,8>;
  map<array<int,3>,map<Key,vector<array<int,6>>>> groups;
  int b,c,s,d,b0,b1,c0,c1,s0,s1,fb,fc,m,fu;
  while(cin>>b>>c>>s>>d>>b0>>b1>>c0>>c1>>s0>>s1>>fb>>fc>>m>>fu){
    int pa=b+c-fb-fc-m,pb=b-fb,ps=p-fu,e=ps-pa-pb+1;
    if(m||e<0||e>2||pb<e+3||pa<e+3||p-ps<e+3)continue;
    groups[{pa,pb,e}][{b,c,s,d,fb,fc,m,fu}].push_back({b0,b1,c0,c1,s0,s1});
  }
  long long shapes=0, checks=0, passed=0, rows=0;
  set<Key> surviving;
  for(auto &[key, profiles]:groups){
    auto [pa,pb,e]=key;
    for(int ha=0;ha<=e;ha++)for(M A:hulls(pa,ha)){
      int L=pa+ha;if(reflect(A,L)<A)continue;
      for(int hb=0;hb<=e;hb++)for(M F:hulls(pb,hb)){
        int len=pb+hb;
        for(int t=0;t+len<=L;t++){
          M B=F<<t;if(B&~A)continue;
          M P=sum(A,B),C=A&~B;
          if(pc(P)-pa-pb+1!=e||e<max(ha,hb))continue;
          shapes++;
          for(auto &[k,splits]:profiles){
            auto [b,c,s,d,fb,fc,m,fu]=k;
            R r{b,c,s,d,fb,fc,m,fu,pa,pb,c-fc,p-fu,s-p+fu};
            checks++;
            if(!feasiblePS(r,A,B,C,P,0,B,C,0,0))continue;
            passed++;surviving.insert(k);
            for(auto q:splits){
              cout<<A<<" "<<B;
              for(int x:k)cout<<" "<<x;
              for(int x:q)cout<<" "<<x;
              cout<<"\n";rows++;
            }
          }
        }
      }
    }
  }
  cerr<<"shapes "<<shapes<<" checks "<<checks<<" relaxed_geometry_pairs "<<passed<<" geometric_profiles "<<surviving.size()<<" parity_rows "<<rows<<"\n";
}
