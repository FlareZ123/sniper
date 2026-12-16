// Exhaustive E=32,33,34 all-heavy eight-owner mixed-array census, row sum 13.
// Optional argument selects the mass E (default 34).
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using LL=long long;
int target=34;int bit[8][8];int C2(int x){return x*(x-1)/2;}
struct Type{int d,e,m,p;};
struct Pat{array<unsigned char,8>x;array<unsigned char,8>degree;U a,b;};
vector<Type>T;vector<vector<int>> mults;vector<int> chosen;
void cols(int first,int k,int E,int P){if(!k){if(E==target)mults.push_back(chosen);return;}for(int j=first;j<(int)T.size();j++){auto t=T[j];if(E+t.m>target||P+t.p>56||E+k*t.m>target)continue;chosen.push_back(j);cols(j,k-1,E+t.m,P+t.p);chosen.pop_back();}}
vector<Pat> pats[8];array<int,8> typ;array<array<int,8>,8> G;set<array<int,64>> canonical;LL nodes=0,leaves=0,rootp=0;map<int,int> costs;int Ptotal;
U pairmask(int s){U x=0;for(int i=0;i<8;i++)if(s>>i&1)for(int j=0;j<i;j++)if(s>>j&1)x|=1u<<bit[i][j];return x;}
void prep(int z,Type t){pats[z].clear();int own=1<<z;for(int p=0;p<256;p++)if((p&own)&&__builtin_popcount((unsigned)p)==t.d+1)for(int q=p;q;q=(q-1)&p)if((q&own)&&__builtin_popcount((unsigned)q)==t.e+1){Pat x{};x.a=pairmask(p);x.b=pairmask(q);for(int i=0;i<8;i++){if(i!=z)x.x[i]=((p>>i)&1)+((q>>i)&1);x.degree[i]=((p>>i)&1)*t.d+((q>>i)&1)*t.e;}pats[z].push_back(x);}}
bool valid(const Pat&p,U a,U b,const array<int,8>&rs,const array<int,8>&ds){if((p.a&b)||(p.b&a))return false;for(int i=0;i<8;i++)if(rs[i]+p.x[i]>10||ds[i]+p.degree[i]>14)return false;return true;}
void leaf(array<int,8> rs){leaves++;for(int i=0;i<8;i++)G[i][i]=13-rs[i];array<int,64> best;best.fill(99);array<int,8> p; iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<8;i++)if(typ[p[i]]!=typ[i]){ok=false;break;}if(!ok)continue;array<int,64> code;for(int i=0;i<8;i++)for(int j=0;j<8;j++)code[8*i+j]=G[p[i]][p[j]];best=min(best,code);}while(next_permutation(p.begin(),p.end()));if(canonical.insert(best).second){int J=0;for(int x:best)J+=C2(x);costs[J]++;cout<<"G "<<J;for(int x:best)cout<<" "<<x;cout<<"\n"<<flush;}}
void dfs(int todo,U a,U b,array<int,8> rs,array<int,8> ds,int depth){nodes++;if(!todo){leaf(rs);return;}int mxD[8]{},mnD[8]{},best=-1,nBest=INT_MAX;vector<const Pat*> options;
 for(int z=0;z<8;z++)if(todo>>z&1){int mx[8]{},mn[8];fill(mn,mn+8,15);vector<const Pat*> vs;for(auto&p:pats[z])if(valid(p,a,b,rs,ds)){vs.push_back(&p);for(int i=0;i<8;i++){mx[i]=max(mx[i],(int)p.degree[i]);mn[i]=min(mn[i],(int)p.degree[i]);}}if(vs.empty())return;for(int i=0;i<8;i++){mxD[i]+=mx[i];mnD[i]+=mn[i];}if((int)vs.size()<nBest){best=z;nBest=vs.size();options=move(vs);}}
 for(int i=0;i<8;i++)if(ds[i]+mnD[i]>14||ds[i]+mxD[i]<14-2*(56-Ptotal))return;
 // Permute unprocessed labels of identical column type whose entries in
 // every processed column agree, fixing all processed labels and best.
 bool equiv[8][8]{};for(int i=0;i<8;i++)if(i!=best&&(todo>>i&1))for(int j=i+1;j<8;j++)if(j!=best&&(todo>>j&1)&&typ[i]==typ[j]){bool ok=true;for(int z=0;z<8;z++)if(!(todo>>z&1)&&G[i][z]!=G[j][z])ok=false;equiv[i][j]=ok;}
 for(auto pp:options){const Pat&p=*pp;bool ok=true;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)if(equiv[i][j]&&p.x[i]<p.x[j])ok=false;if(!ok)continue;if(depth==0)rootp++;auto nr=rs,nd=ds;for(int i=0;i<8;i++){nr[i]+=p.x[i];nd[i]+=p.degree[i];G[i][best]=p.x[i];}dfs(todo^(1<<best),a|p.a,b|p.b|(a&p.a),nr,nd,depth+1);}
}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);int k=0;for(int i=0;i<8;i++)for(int j=0;j<i;j++)bit[i][j]=bit[j][i]=k++;for(int d=0;d<=7;d++)for(int e=0;e<=d;e++)T.push_back({d,e,d+e,C2(d+1)+C2(e+1)}); // need types ordered by mass for early break in cols
 sort(T.begin(),T.end(),[](auto a,auto b){return tie(a.m,a.d,a.e)<tie(b.m,b.d,b.e);});cols(0,8,0,0);cerr<<"multisets "<<mults.size()<<"\n";int c=0;for(auto ts:mults){copy(ts.begin(),ts.end(),typ.begin());Ptotal=0;for(int z=0;z<8;z++){prep(z,T[typ[z]]);Ptotal+=T[typ[z]].p;}LL n0=nodes,l0=leaves,r0=rootp,s0=canonical.size();dfs(255,0,0,{}, {},0);cout<<"type "<<c++<<" P "<<Ptotal<<" roots "<<rootp-r0<<" nodes "<<nodes-n0<<" leaves "<<leaves-l0<<" canonical "<<canonical.size()-s0<<"\n"<<flush;}cout<<"TOTAL nodes "<<nodes<<" leaves "<<leaves<<" canonical "<<canonical.size()<<" costs";for(auto [k,v]:costs)cout<<" "<<k<<":"<<v;cout<<"\n";}
