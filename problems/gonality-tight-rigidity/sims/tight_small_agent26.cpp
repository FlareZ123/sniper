// Exact Q1.1 small-order census. Compile: g++ -O3 -std=c++17 tight_small_agent26.cpp -o tight
// Run: ./tight 2 4; ./tight 3 5; ./tight 4 6; ./tight 5 3
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Comp {vector<vector<int>> v; unordered_map<U,int> id;};
int n; vector<Comp> C; vector<vector<int>> A; vector<pair<int,int>> pairs; vector<int> p;
U enc(const vector<int>& a){U k=0; for(int i=0;i<n;i++) k|=U(a[i])<<(4*i);return k;}
void comps(int i,int r,vector<int>&v,Comp&c){if(i==n-1){v[i]=r;c.id[enc(v)]=c.v.size();c.v.push_back(v);return;} for(int k=0;k<=r;k++){v[i]=k;comps(i+1,r-k,v,c);}}
int findp(int i){return p[i]==i?i:p[i]=findp(p[i]);}
void unite(int x,int y){x=findp(x);y=findp(y);if(x!=y)p[x]=y;}
vector<array<U,3>> cuts;
bool getcuts(){cuts.clear();int full=(1<<n)-1;for(int u=1;u<full;u++){vector<int>x(n),y(n);int total=0;for(auto [i,j]:pairs){if(((u>>i)^(u>>j))&1){int k=A[i][j];total+=k;if(u>>i&1)x[i]+=k,y[j]+=k;else x[j]+=k,y[i]+=k;}}if(!total)return false; bool ok=false;for(int t:x)if(t>=2)ok=true;if(!ok)return false; if((u&1)&&total<=n+1)cuts.push_back({U(total),enc(x),enc(y)});}return true;}
struct RR{int count=0,full=0;};
RR ranktest(int d,int rank){int m=C[d].v.size();p.resize(m);iota(p.begin(),p.end(),0);for(auto [w,a,b]:cuts){if(w>(U)d)continue;for(auto &r:C[d-w].v){U s=enc(r);unite(C[d].id.at(s+a),C[d].id.at(s+b));}}vector<U> supports(m);vector<bool> f(m);int goal=rank==1?n:n*(n+1)/2; U target=(U(1)<<goal)-1;for(int i=0;i<m;i++){auto&v=C[d].v[i];int root=findp(i);U bits=0;if(rank==1){for(int j=0;j<n;j++)if(v[j])bits|=U(1)<<j;}else{int k=0;for(int j=0;j<n;j++)for(int l=j;l<n;l++,k++)if(v[j]&&v[l]&&(j!=l||v[j]>=2))bits|=U(1)<<k;}supports[root]|=bits;f[root]=f[root]||all_of(v.begin(),v.end(),[](int a){return a>0;});}RR r;for(int i=0;i<m;i++)if(supports[i]==target){r.count++;r.full+=f[i];}return r;}
long long tested=0,robust=0,gonn=0,tight=0;bool test(){tested++;if(!getcuts())return false;robust++;if(ranktest(n-1,1).count)return false;gonn++;RR r=ranktest(n+1,2);if(!r.count)return false;tight++;if(!r.full){cout<<"COUNTEREXAMPLE ";for(auto [i,j]:pairs)cout<<A[i][j]<<' ';cout<<" classes="<<r.count<<endl;return true;}return false;}
void init(int k){n=k;C.resize(n+2);A.assign(n,vector<int>(n));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);for(int d=0;d<=n+1;d++){vector<int>v(n);comps(0,d,v,C[d]);}}
int main(int argc,char**argv){if(argc<3)return 2;int k=atoi(argv[1]), cap=atoi(argv[2]);if(k<2||k>6||cap<1||cap>8)return 2;init(k);long long lim=argc>3?atoll(argv[3]):0;mt19937_64 rng(293052);bool bad=false;if(lim){for(long long t=0;t<lim;t++){for(auto [i,j]:pairs)A[i][j]=A[j][i]=rng()%(cap+1);if(test()){bad=true;break;}}}else{long long N=1;for(auto e:pairs)N*=cap+1;for(long long t=0;t<N;t++){long long x=t;for(auto [i,j]:pairs){A[i][j]=A[j][i]=x%(cap+1);x/=cap+1;}if(test()){bad=true;break;}}}cout<<"n="<<n<<" cap="<<cap<<" tested="<<tested<<" robust="<<robust<<" gon=n="<<gonn<<" tight="<<tight<<endl;return bad?1:0;}
