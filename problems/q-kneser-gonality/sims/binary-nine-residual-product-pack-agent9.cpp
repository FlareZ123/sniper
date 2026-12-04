// Exact product-support packing certificate for binary degree five.
// Build: g++ -O3 -std=c++17 binary-nine-residual-product-pack-agent9.cpp -o check
// Run: ./check 16, ./check 17, ./check 18, ./check 19
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using U64=uint64_t;
U M[32][32],I[32],B[32],cols[5];U64 counts[33]={};unordered_map<U,vector<U>> cand;U64 memberships=0;
int target=19, need=12, shard=0, nshards=1;
U LUT[32][4][256];
void ins(U p,U mat,int left,U first){if(!left){cand[p].push_back(mat);memberships++;return;}for(U a=first;a<32;a++)if(!(p>>a&1))ins(p|(1u<<a),mat,left-1,a+1);}
void insert(U p,U mat){int n=__builtin_popcount(p);if(n<=target)ins(p,mat,target-n,1);}
void rec(int k,U span,U products){if(k==5){U n=__builtin_popcount(products);counts[n]++;U mat=0;for(int j=0;j<5;j++)mat|=cols[j]<<(5*j);if(n<=target)insert(products,mat);return;}for(U b=1;b<32;b++)if(!(span>>b&1)&&(k||b==1)){U sp=span,prod=products;cols[k]=b;for(U w=0;w<(1u<<k);w++){U v=B[w]^b;B[w|(1u<<k)]=v;sp|=1u<<v;prod|=1u<<M[w|(1u<<k)][v];}rec(k+1,sp,prod);}}
U scale(U S,U b){return LUT[b][0][S&255]|LUT[b][1][S>>8&255]|LUT[b][2][S>>16&255]|LUT[b][3][S>>24];}
U scale_mat(U A,U b){U z=0;for(int j=0;j<5;j++)z|=M[(A>>(5*j))&31][b]<<(5*j);return z;}
bool inv(U A){U piv[5]={};for(int j=0;j<5;j++){U a=A>>(5*j)&31;while(a){int k=__builtin_ctz(a);if(!piv[k]){piv[k]=a;break;}a^=piv[k];}if(!a)return false;}return true;}
vector<U> answer;U64 nodes=0;
bool dfs(vector<vector<U>> groups,int need){nodes++;if(need==0)return true;if(int(groups.size())<need)return false;int i=min_element(groups.begin(),groups.end(),[](auto&a,auto&b){return a.size()<b.size();})-groups.begin();auto v=groups[i];groups.erase(groups.begin()+i);for(U B:v){auto g=groups;for(auto&h:g)h.erase(remove_if(h.begin(),h.end(),[&](U A){return !inv(A^B);}),h.end());g.erase(remove_if(g.begin(),g.end(),[](auto&h){return h.empty();}),g.end());if(int(g.size())<need-1)continue;answer.push_back(B);if(dfs(move(g),need-1))return true;answer.pop_back();}return dfs(move(groups),need);}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);need=31-target;if(argc>2)shard=atoi(argv[2]);if(argc>3)nshards=atoi(argv[3]);assert(target>=16&&target<=19&&nshards>0&&shard>=0&&shard<nshards);for(U a=0;a<32;a++)for(U b=0;b<32;b++){U x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&32)x^=37;}M[a][b]=z;if(z==1)I[a]=b;}for(U a=1;a<32;a++)assert(I[a]);for(U b=1;b<32;b++)for(int j=0;j<4;j++)for(U m=1;m<256;m++)LUT[b][j][m]=LUT[b][j][m&(m-1)]|(1u<<M[j*8+__builtin_ctz(m)][b]);if(target>=19)cand.reserve(5000000);rec(0,1,1);U64 sum=0;for(int n=0;n<33;n++)if(counts[n]){cout<<"size "<<n<<" normalized "<<counts[n]<<endl;sum+=counts[n];}assert(sum==322560);cout<<"candidate U "<<cand.size()<<" memberships "<<memberships<<endl;
U64 types=0,yes=0,pass=0,maxcov=0,totalpass=0;for(auto&[S,v]:cand){assert((S&3)==3);if((S>>2)%nshards!=U(shard))continue;bool canonical=true;for(U bits=S&~3u;bits;bits&=bits-1){U b=__builtin_ctz(bits),T=scale(S,I[b]);if(T<S&&cand.count(T)){canonical=false;break;}}if(!canonical)continue;
vector<vector<U>> groups;U64 nm=0;for(U bits=S&~1u;bits;bits&=bits-1){U b=__builtin_ctz(bits);auto it=cand.find(scale(S,I[b]));if(it==cand.end())continue;vector<U> g;for(U A:it->second)g.push_back(scale_mat(A,b));nm+=g.size();groups.push_back(move(g));}maxcov=max(maxcov,U64(groups.size()));if(int(groups.size())<need)continue;types++;pass+=groups.size();totalpass+=nm*groups.size();answer.clear();bool ok=dfs(move(groups),need);if(ok){yes++;cout<<"PACK U "<<S<<" nmat "<<nm<<" witness";for(U b:answer)cout<<" "<<b;cout<<endl;}}
cout<<"target="<<target<<" need="<<need<<" shard="<<shard<<"/"<<nshards<<" represented supports="<<pass<<" memberships="<<totalpass<<" maxcov="<<maxcov<<" types="<<types<<" yes="<<yes<<" nodes="<<nodes<<endl;
assert(yes==0);}
