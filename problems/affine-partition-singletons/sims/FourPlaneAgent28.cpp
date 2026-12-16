// Exhaust the fourth normal after the two-marginal A12 slice classification.
#define DIRTY_SLICE_LIBRARY
#include "DirtyCycleSlicesAgent28.cpp"
using U=uint32_t;
int main(){init();vector<int>C={1,4,13,16};auto inC=[&](int x){return find(C.begin(),C.end(),x)!=C.end();};
 W arrays=0,gen=0,conc=0,genhit=0,conchit=0,passes=0;
 for(Triple d:{Triple{1,2,15},Triple{2,6,14}}){
  map<int,vector<Slice>>opts;
  for(int x:{0,2,3,6}){Marg M{};for(int y=0;y<17;y++){M[y]=!inC(y);for(int a:C)M[y]+=a*x%17==y;}Solver s(d,M,M,false);s.dfs(17);opts[x]=move(s.solutions);cout<<"triple "<<d[0]<<","<<d[1]<<","<<d[2]<<" x "<<x<<" options "<<opts[x].size()<<endl;}
  vector<int>xs;vector<vector<Slice>>all;
  for(int x=0;x<17;x++)if(!inC(x)){xs.push_back(x);bool found=false;for(int r:{0,2,3,6})for(int a:C)if(!found&&r*a%17==x){found=true;vector<Slice>v=opts[r];for(auto&p:v)for(int&q:p)q=17*(a*(q/17)%17)+a*(q%17)%17;all.push_back(move(v));}assert(found);}
  vector<array<int,3>>H;
  auto dfs=[&](auto&&self,int i)->void{
   if(i==(int)xs.size()){
    arrays++;assert(H.size()==221);
    for(int b=1;b<17;b++)for(int c=1;c<17;c++){gen++;U supp=0;for(auto p:H){supp|=1u<<((p[0]+b*p[1]+c*p[2])%17);if(supp==((1u<<17)-1))break;}genhit+=__builtin_popcount(supp)<=13;}
    for(int c=1;c<17;c++){conc++;U supp=0;for(auto p:H)supp|=1u<<((p[1]+c*p[2])%17);
     if(__builtin_popcount(supp)>13)continue;conchit++;
     for(int a=1;a<17;a++)for(int e=0;e<17;e++){
      bool ok=true;for(int u=0;u<17;u++)if((supp>>u&1)&&inC((a*u+e)%17))ok=false;
      if(!ok)continue;int mc[17][17]{};for(auto p:H)mc[p[0]][(a*(p[1]+c*p[2])+e)%17]++;
      for(int x=0;x<17;x++)for(int y=0;y<17;y++){int want=0;if(!inC(x)){want=!inC(y);for(int h:C)want+=h*x%17==y;}ok&=mc[x][y]==want;}
      passes+=ok;
     }
    }
    return;
   }
   for(auto&s:all[i]){for(int p:s)H.push_back({xs[i],p/17,p%17});self(self,i+1);H.resize(H.size()-17);}
  };dfs(dfs,0);
 }
 cout<<"ARRAYS "<<arrays<<" general "<<gen<<" missing4 "<<genhit<<" concurrent "<<conc<<" missing4 "<<conchit<<" marginal passes "<<passes<<endl;
 assert(arrays==514&&gen==131584&&genhit==0&&conc==8224&&conchit==2&&passes==0);
}
