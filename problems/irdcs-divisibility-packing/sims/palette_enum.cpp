#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Row{U p;int d;};
struct E{int n;U full;vector<Row> inc[64];unordered_set<U> pal;uint64_t nodes=0,sols=0,limit;bool abort=false;E(int n_,int mind,uint64_t lim):n(n_),limit(lim){full=(U(1)<<n)-1;for(int d=mind;d<n;d++)for(int a=1;a<=min(d,n-d);a++){U p=0;for(int x=a;x<=n;x+=d)p|=U(1)<<(x-1);for(U b=p;b;b&=b-1)inc[__builtin_ctzll(b)].push_back({p,d});}}
void dfs(U occ,U used){if(++nodes>limit){abort=true;return;}if(occ==full){sols++;pal.insert(used);return;}int best=INT_MAX,bp=-1;for(U bits=full^occ;bits;bits&=bits-1){int p=__builtin_ctzll(bits),cnt=0;for(auto r:inc[p])if(!(r.p&occ)&&!(used&(U(1)<<r.d))){if(++cnt>=best)break;}if(!cnt)return;if(cnt<best){best=cnt;bp=p;if(cnt==1)break;}}for(auto r:inc[bp])if(!(r.p&occ)&&!(used&(U(1)<<r.d))){dfs(occ|r.p,used|(U(1)<<r.d));if(abort)return;}}
};
int main(int argc,char**argv){if(argc!=4)return 2;int n=atoi(argv[1]),mind=atoi(argv[2]);if(n<1||n>33||mind!=2)return 2;E e(n,mind,atoll(argv[3]));e.dfs(0,0);cerr<<n<<" "<<mind<<" "<<e.nodes<<" "<<e.sols<<" "<<e.pal.size()<<" "<<e.abort<<endl;vector<U> v(e.pal.begin(),e.pal.end());sort(v.begin(),v.end());for(U p:v)cout<<p<<"\n";}
