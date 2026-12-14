// Agent 30: exhaustive centered covering-matching cyclic seed search.
// C++17 GCC/Clang with unsigned __int128, all q <= 127.
#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
int n,k,need; U all,nbA[128],nbB[128]; long long nodes=0,limit=2000000; bool limited=false;
struct State{U at,af,bt,bf;}; State sol;
inline int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
inline int low(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
inline U bit(int x){return U(1)<<x;}
inline bool prop(State &z){
  while(1){auto old=z; z.at|=z.bf; z.bt|=z.af;
    if((z.at&z.af)||(z.bt&z.bf)||pc(all&~(z.af|z.bf))<need)return false;
    U mask=all&~z.af;
    while(mask){int i=low(mask);mask&=mask-1;U p=z.bt&nbA[i];if(p&&(p&(p-1)))z.af|=bit(i); else if(p&&(z.at&bit(i)))z.bf|=nbA[i]&~p;}
    mask=all&~z.bf;
    while(mask){int i=low(mask);mask&=mask-1;U p=z.at&nbB[i];if(p&&(p&(p-1)))z.bf|=bit(i); else if(p&&(z.bt&bit(i)))z.af|=nbB[i]&~p;}
    if((z.at&z.af)||(z.bt&z.bf)||(z.af&z.bf))return false;
    if(old.at==z.at&&old.af==z.af&&old.bt==z.bt&&old.bf==z.bf)return true;
  }
}
inline bool verify(State z){if(pc(z.at)+pc(z.bt)<n+need||(z.at|z.bt)!=all)return false;for(int i=0;i<n;i++){if((z.at&bit(i))&&pc(z.bt&nbA[i])>1)return false;if((z.bt&bit(i))&&pc(z.at&nbB[i])>1)return false;}return true;}
bool dfs(State z){
  if(++nodes>limit){limited=true;return false;}
  if(!prop(z))return false;
  U freeA=all&~(z.at|z.af),freeB=all&~(z.bt|z.bf);
  if(!(freeA|freeB)){if(verify(z)){sol=z;return true;}return false;}
  int best=-1,side=0,score=-1000;U m=freeA|freeB;
  while(m){int i=low(m);m&=m-1;U b=bit(i);
    if(freeA&b){int s=5*pc(nbA[i]&z.bt)+2*pc(nbA[i]&z.bf)+pc(nbB[i]&(z.at|z.af))+3*bool(z.bt&b);if(s>score){best=i;side=0;score=s;}}
    if(freeB&b){int s=5*pc(nbB[i]&z.at)+2*pc(nbB[i]&z.af)+pc(nbA[i]&(z.bt|z.bf))+3*bool(z.at&b);if(s>score){best=i;side=1;score=s;}}
  }
  U b=bit(best);State a=z,c=z;if(side==0){a.at|=b;c.af|=b;}else{a.bt|=b;c.bf|=b;}
  if(dfs(a))return true;if(limited)return false;return dfs(c);
}
bool sidon(vector<int> s){U d=0;for(int x:s)for(int y:s)if(x!=y){U b=bit((x-y+n)%n);if(d&b)return false;d|=b;}return true;}
bool orbitmin(vector<int> s){U mask=0;for(int x:s)mask|=bit(x);for(int u=2;u<n;u++)if(gcd(u,n)==1){U m=0;for(int x:s)m|=bit(x*u%n);if(m<mask)return false;}return true;}
void print(U a){for(int i=0;i<n;i++)if(a&bit(i))cout<<i<<",";}
long long tested=0,totalnodes=0,limits=0;
bool solve(vector<int> s){
  if(!sidon(s)||!orbitmin(s))return false;
  for(int x=0;x<n;x++){nbA[x]=nbB[x]=0;for(int y:s){nbA[x]|=bit((x-y+n)%n);nbB[x]|=bit((x+y)%n);}}
  ++tested;nodes=0;limited=false;
  State z={1,0,1,0};
  if(dfs(z)){
    cout<<"FOUND n="<<n<<" k="<<k<<" delta="<<pc(sol.at&sol.bt)<<" nodes="<<nodes<<" S=";for(int x:s)cout<<x<<",";cout<<" A=";print(sol.at);cout<<" Bminus=";print(sol.bt);cout<<"\n"<<flush;return true;}
  totalnodes+=nodes;limits+=limited;return false;
}
bool rec(vector<int> &s,int at){if((int)s.size()==k)return solve(s);for(int i=at;i<=n-(k-(int)s.size());i++){s.push_back(i);if(rec(s,i+1))return true;s.pop_back();}return false;}
int main(int argc,char**argv){
  if(argc<4){cerr<<"usage: k low_q high_q [node_cap] [fixed_need]\n";return 2;}
  k=atoi(argv[1]);int lo=atoi(argv[2]),hi=atoi(argv[3]);
  if(k<2||k>8||lo<1||hi>127||hi<lo){cerr<<"invalid bounds\n";return 2;}
  if(argc>=5)limit=atoll(argv[4]);
  for(n=lo;n<=hi;n++){all=bit(n)-1;long long power=1;for(int i=1;i<k;i++)power*=9;need=n*n/power+1;if(argc>=6)need=atoi(argv[5]);if(need<1)need=1;tested=totalnodes=limits=0;vector<int>s={0};bool found=rec(s,1);cerr<<"n="<<n<<" need="<<need<<" tested="<<tested<<" totalnodes="<<totalnodes<<" limits="<<limits<<" found="<<found<<"\n";if(found)return 0;if(limits)return 3;}}
