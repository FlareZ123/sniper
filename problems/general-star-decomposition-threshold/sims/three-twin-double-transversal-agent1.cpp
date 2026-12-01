// Exact minimum-cardinality double transversal enumeration on switched three-twin instances.
// Not a census over regular graphs. Usage: ./checker 15 100000; ./checker 20 10000.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
mt19937_64 rng(31239);
int kth(U x,int k){while(k--)x&=x-1;return __builtin_ctzll(x);}
int pc(U x){return __builtin_popcountll(x);}
bool feas(const vector<U>&row,U s){
 vector<U>a;
 for(U r:row){int t=pc(s&r);if(t<2)return false;while(t-->2)a.push_back(s&r);}
 if(a.size()>pc(s))return false;
 vector<int> mt(64,-1);
 function<bool(int,U&)>aug=[&](int i,U& seen){
  U b=a[i]&~seen;while(b){int x=__builtin_ctzll(b);b&=b-1;
   if(seen>>x&1)continue;seen|=1ull<<x;
   if(mt[x]<0||aug(mt[x],seen)){mt[x]=i;return true;}}
  return false;};
 for(int i=0;i<(int)a.size();i++){U seen=0;if(!aug(i,seen))return false;}
 return true;
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 int n=atoi(argv[1]),m=4*n/5,tests=atoi(argv[2]);
 if(n<10||n>=63||n%5)return 2;
 for(int trial=0;trial<tests;trial++){
  vector<U> r(m);
  for(int i=0;i<m;i++)r[i]=31ull<<(5*(i/4));
  for(int j=0;j<100*n;j++){
   int a=3+rng()%(m-3),b=3+rng()%(m-3);
   U x=r[a]&~r[b],y=r[b]&~r[a];if(!x||!y)continue;
   U z=(1ull<<kth(x,rng()%pc(x)))|(1ull<<kth(y,rng()%pc(y)));
   r[a]^=z;r[b]^=z;
  }
  for(int k=m/2;k<=n;k++){
   int good=0,bad=0;U wit=0;U s=(1ull<<k)-1,lim=1ull<<n;
   while(s<lim){
    bool ok=true;for(U a:r)if(pc(a&s)<2){ok=false;break;}
    if(ok){if(feas(r,s))good++;else{bad++;wit=s;}}
    U u=s&-s,v=s+u;s=v+(((v^s)/u)>>2);
   }
   if(good+bad){
    if(bad){cout<<"BAD n="<<n<<" trial="<<trial<<" k="<<k<<" good="<<good<<" bad="<<bad<<" witness="<<wit<<" rows=";
     for(U a:r)cout<<a<<",";cout<<endl;return 0;}
    break;
   }
  }
  if(trial%1000==0)cerr<<"trial="<<trial<<endl;
 }
 cout<<"no bad minimum"<<endl;
}
