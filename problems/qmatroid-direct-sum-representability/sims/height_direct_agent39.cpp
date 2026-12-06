// Exact ordinary F2[X] product incidence and complete echelon DFS.
// Usage: g++ -O3 -std=c++17 height_direct_agent39.cpp -o height
//        ./height 5 5; ./height 6 6; ./height 7 7; ./height 8 6
#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
U mul(U a,U b){U c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;}return c;}
int n,s,D,lim,words; vector<U> bs,vs={0}; vector<uint64_t> visits; vector<uint64_t> bad;
void precompute(){lim=1<<(D+1);words=(lim+63)/64;bad.resize((size_t)lim*words);int P=1<<(D+n);vector<int> head(P,-1);size_t N=(size_t)(lim-1)*((1<<n)-1);vector<U> v(N);vector<int> next(N);int i=0;for(U b=1;b<(U)lim;b++)for(U a=1;a<(1U<<n);a++){U p=mul(a,b);v[i]=b;next[i]=head[p];head[p]=i++;}uint64_t groups=0,collisions=0;for(int h:head){if(h<0||next[h]<0)continue;groups++;for(int i=h;i!=-1;i=next[i])for(int j=next[i];j!=-1;j=next[j]){U a=v[i],b=v[j];assert(a!=b);bad[(size_t)a*words+b/64]|=1ULL<<(b%64);bad[(size_t)b*words+a/64]|=1ULL<<(a%64);collisions++;}}cerr<<"product pairs "<<N<<" groups "<<groups<<" pair collisions "<<collisions<<endl;}
bool dfs(int k,int low){if(k==s){cout<<"WITNESS n="<<n<<" s="<<s<<" :";for(U b:bs)cout<<" "<<b;cout<<endl;return true;}int d=n+k-1;U maxc=1ULL<<(n-1);for(U c=0;c<maxc;c++){U b=(1U<<d)|(c&((1U<<low)-1))|((c>>low)<<(low+1));visits[k]++;bool good=true;for(U v:vs){size_t off=(size_t)(v^b)*words;for(U w:vs)if(w&&(bad[off+w/64]>>(w%64)&1)){good=false;break;}if(!good)break;}if(!good)continue;int z=vs.size();for(int i=0;i<z;i++)vs.push_back(vs[i]^b);bs.push_back(b);if(dfs(k+1,low))return true;bs.pop_back();vs.resize(z);}return false;}
int main(int argc,char**argv){n=atoi(argv[1]);s=atoi(argv[2]);D=n+s-2;assert(D+n<31);visits.resize(s);precompute();for(int l=0;l<n;l++){for(U c=0;c<(1U<<l);c++){U b=(1U<<l)|c;bs={b};vs={0,b};visits[0]++;if(dfs(1,l))goto end;}}cout<<"NO n="<<n<<" s="<<s<<endl;end:for(int i=0;i<s;i++)cout<<visits[i]<<" ";cout<<endl;}
