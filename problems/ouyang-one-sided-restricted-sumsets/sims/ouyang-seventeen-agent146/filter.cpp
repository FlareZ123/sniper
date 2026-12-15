#include <map>
#include <tuple>
#include <string>
#define main scalar_main
#include "scalar.cpp"
#undef main
int main(){
 std::map<std::tuple<int,int,V>,bool> cache;
 std::string s;uint64_t cases=0,passed=0,shapes=0,outshapes=0;
 while(cin>>s){
  assert(s=="SURV");int p,W,r0,live,B[N];cin>>p>>W>>r0>>live;
  for(int &b:B)cin>>b;
  int hist[128]={};
  for(int i=0;i<N;++i)for(int j=0;j<i;++j){
   int d=abs(B[i]-B[j]);++hist[min(d,p-d)];
  }
  w.fill(0);r=0;
  for(int d=1;d<=p/2;++d)if(hist[d])w[r++]=hist[d];
  assert(r==r0);sort(w.begin(),w.begin()+r,greater<int>());
  assert(w[0]==W);modep=p;++shapes;
  int keep=0;
  for(int m=N;m<=2*N-4;++m)if(live>>(m-N)&1){
   ++cases;auto key=make_tuple(p,m,w);auto it=cache.find(key);
   bool ok;
   if(it!=cache.end())ok=it->second;
   else{
    rows.clear();int c=p-m-H;
    bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
    addrow(p,m,noF);
    if(!rows.empty())test();
    ok=!rows.empty()&&rows[0].split!=0;
    cache.emplace(key,ok);
   }
   if(ok){keep|=1<<(m-N);++passed;}
  }
  if(keep){
   ++outshapes;cout<<"SURV "<<p<<" "<<W<<" "<<r<<" "<<keep;
   for(int b:B)cout<<" "<<b;
   cout<<"\n";
  }
 }
 cerr<<"FILTER "<<shapes<<" "<<cases<<" "<<outshapes<<" "<<passed<<" cache="<<cache.size()<<"\n";
}
