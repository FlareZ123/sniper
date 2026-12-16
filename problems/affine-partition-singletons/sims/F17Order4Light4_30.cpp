#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <set>
#include <unordered_map>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int P=17,F=32;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Vec=array<uint8_t,F>;
struct Mon{int i,j,e;};
uint64_t encode(const Vec&v,const vector<int>&inds){uint64_t x=0;for(int f:inds)x=x*P+v[f];return x;}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0;vector<unsigned> masks;for(unsigned m=0;m<(1u<<17);m++)if(__builtin_popcount(m)==7){bool keep=true;for(int a=1;a<P&&keep;a++)for(int b=0;b<P&&keep;b++){unsigned v=0;for(int t=0;t<P;t++)if(m>>t&1)v|=1u<<mod(a*t+b);if(v<m)keep=false;}if(keep)masks.push_back(m);}assert(masks.size()==75);
 for(int k:{1,3}){if(sel&&k!=sel)continue;vector<Mon>M;vector<int> low,degree2;for(int e=1;e<=8;e++)for(int j=0;j<=e;j++){int i=e-j;if((i+k*j)%4==0){if(e<=4)low.push_back(M.size());if(e==2)degree2.push_back(M.size());M.push_back({i,j,e});}}assert(M.size()<=F);int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 Vec val[72]{};unordered_map<uint64_t,int> lookup;vector<int> uv[P];for(int a=0;a<72;a++){for(int f=0;f<(int)M.size();f++)val[a][f]=mod(powm(reps[a][0],M[f].i)*powm(reps[a][1],M[f].j));auto q=encode(val[a],low);assert(!lookup.count(q));lookup[q]=a;if(k==3)uv[val[a][degree2[0]]].push_back(a);}
 // Normalizer orbits of ordered pairs of order-four point orbits.
 vector<array<int,3>> gen; // transformed orbit ids for generators, separately below
 int G[3][72];for(int a=0;a<72;a++){int x=reps[a][0],y=reps[a][1];G[0][a]=oid[y][x];G[1][a]=oid[3*x%P][y];G[2][a]=oid[mod(x+y)][y];}bool used[72*72]{};vector<pair<int,int>> pairs;for(int a=0;a<72;a++)for(int b=0;b<72;b++){int z=a*72+b;if(used[z])continue;pairs.push_back({a,b});vector<int> q{z};used[z]=true;for(size_t i=0;i<q.size();i++)for(int g=0;g<(k==1?3:2);g++){int w=G[g][q[i]/72]*72+G[g][q[i]%72];if(!used[w])used[w]=true,q.push_back(w);}}cerr<<"k="<<k<<" pairreps="<<pairs.size()<<endl;
 uint64_t all=0;for(unsigned mask:masks){vector<int> L;for(int t=0;t<P;t++)if(mask>>t&1)L.push_back(t);int C[2][7][5]{};for(int d:{3,5})for(int t=0;t<7;t++)for(int a=0;a<d;a++){int v=1;for(int b=0;b<d;b++)if(a!=b)v=mod(v*(L[t]-L[b])*inv(L[a]-L[b]));C[d==5][t][a]=v;}
 uint64_t count=0;for(auto [a,b]:pairs)for(int c=0;c<72;c++){array<int,7> ids{a,b,c,-1,-1,-1,-1};vector<int> dd,ee;if(k==3){int f=degree2[0];for(int i=3;i<7;i++){int v=0;for(int j=0;j<3;j++)v+=C[0][i][j]*val[ids[j]][f];if(i==3)dd=uv[v%P];if(i==4)ee=uv[v%P];}}else{for(int j=0;j<72;j++)dd.push_back(j),ee.push_back(j);}for(int d:dd)for(int e:ee){ids[3]=d;ids[4]=e;bool ok=true;for(int t=5;t<7;t++){Vec v{};for(int f:low){int s=0;int len=M[f].e+1;for(int j=0;j<len;j++)s+=C[len==5][t][j]*val[ids[j]][f];v[f]=s%P;}auto it=lookup.find(encode(v,low));if(it==lookup.end()){ok=false;break;}ids[t]=it->second;}if(!ok)continue;count++;cout<<"tuple "<<k<<" "<<mask<<" ";for(int a:ids)cout<<a<<",";cout<<"\n";}}
 cerr<<"mask="<<mask<<" tuples="<<count<<endl;all+=count;}
 cerr<<"TOTAL k="<<k<<" tuples="<<all<<endl;
 }
}
