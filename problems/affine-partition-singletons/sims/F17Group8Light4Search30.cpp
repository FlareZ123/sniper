#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int P=17,F=32;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Vec=array<uint8_t,F>;using Mask=array<uint64_t,2>;
struct Mon{int i,j,e,par,d;};
struct Slot{int cand,idx;Vec base,scale;};
struct Cand{unsigned mask;array<int,3> light;array<unordered_set<uint64_t>,5> seen;};
uint64_t encode(const Vec&v,const vector<int>&inds){uint64_t x=0;for(int f:inds)x=x*P+v[f];return x;}
int main(){vector<unsigned> masks;for(unsigned m=0;m<256;m++)if(__builtin_popcount(m)==3){bool keep=true;for(int a=1;a<P;a++){unsigned v=0;for(int t=1;t<=8;t++)if(m>>(t-1)&1){int s=mod(a*t);s=min(s,P-s);v|=1u<<(s-1);}if(v<m)keep=false;}if(keep)masks.push_back(m);}assert(masks.size()==7);
 for(int k:{1,3}){vector<Mon>M;for(int e=1;e<=8;e++)for(int j=0;j<=e;j++){int i=e-j;if((i+k*j)%4==0)M.push_back({i,j,e,j%2,(e-j%2)/2});}assert(M.size()<=F);int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 Vec val[72]{};for(int a=0;a<72;a++)for(int f=0;f<(int)M.size();f++)val[a][f]=mod(powm(reps[a][0],M[f].i)*powm(reps[a][1],M[f].j));Vec center=val[oid[0][1]];vector<Cand>C;unordered_map<uint64_t,vector<Slot>> lookup;vector<int> fixed,free;
 for(unsigned mask:masks){vector<int> light{0},heavy;for(int t=1;t<=8;t++)(mask>>(t-1)&1?light:heavy).push_back(t);int coeff[F][9][4]{};int scale[F][9]{};fixed.clear();free.clear();for(int f=0;f<(int)M.size();f++){auto m=M[f];vector<int> src;if(!m.par)src.push_back(0);for(int a=1;a<4;a++)src.push_back(a);int d=m.d+1;if(d>(int)src.size()){assert(d==(int)src.size()+1);free.push_back(f);d--;}else fixed.push_back(f);for(int t=0;t<=8;t++){int z=m.par?t:1;for(int a=0;a<d;a++)z=mod(z*(t*t-light[src[a]]*light[src[a]]));scale[f][t]=z;for(int a=0;a<d;a++){int u=src[a],tu=light[u],w=m.par?t*inv(tu):1;for(int b=0;b<d;b++)if(a!=b){int tv=light[src[b]];w=mod(w*mod(t*t-tv*tv)*inv(tu*tu-tv*tv));}coeff[f][t][u]=mod(w);}}}
 uint64_t raw=0;for(int a=0;a<72;a++)for(int b=0;b<72;b++)for(int c=0;c<72;c++){Vec v[4]={center,val[a],val[b],val[c]};bool ok=true;array<Vec,5> target{};for(int f:fixed){for(int i=1;i<4;i++){int s=0;for(int j=0;j<4;j++)s+=coeff[f][light[i]][j]*v[j][f];if(s%P!=v[i][f]){ok=false;break;}}if(!ok)break;}if(!ok)continue;int id=C.size();Cand cc;cc.mask=mask;cc.light={a,b,c};C.push_back(move(cc));for(int f=0;f<(int)M.size();f++)for(int i=0;i<5;i++){int s=0;for(int j=0;j<4;j++)s+=coeff[f][heavy[i]][j]*v[j][f];target[i][f]=s%P;}for(int i=0;i<5;i++){Slot slot{};slot.cand=id;slot.idx=i;slot.base=target[i];for(int f:free)slot.scale[f]=inv(scale[f][heavy[i]]);lookup[encode(target[i],fixed)].push_back(slot);}raw++;}
 cout<<"LIGHT k="<<k<<" mask="<<mask<<" fixed="<<fixed.size()<<" free="<<free.size()<<" tuples="<<raw<<endl;
 }
 vector<Mask> rows;for(int d=0;d<=17;d++){Mask m{};for(int t=1;t<P;t++){int j=oid[d==17?0:t][d==17?t:mod(d*t)];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}uint64_t raw=0,passed=0,lf=0,inserted=0;for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++)for(int e=d+1;e<72;e++){raw++;Vec v{};for(int f:fixed)v[f]=(val[a][f]+val[b][f]+val[c][f]+val[d][f]+val[e][f])%P;auto it=lookup.find(encode(v,fixed));if(it==lookup.end())continue;passed++;Mask m{};for(int j:{a,b,c,d,e})m[j/64]|=1ull<<(j%64);bool ok=true;for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(!ok)continue;lf++;for(int f:free)v[f]=(val[a][f]+val[b][f]+val[c][f]+val[d][f]+val[e][f])%P;for(auto &slot:it->second){uint64_t key=0;for(int f:free)key=key*P+mod((v[f]-slot.base[f])*slot.scale[f]);inserted+=C[slot.cand].seen[slot.idx].insert(key).second;}}
 uint64_t surv=0,full=0;for(auto &c:C){auto &s=c.seen;int a=0;for(int i=1;i<5;i++)if(s[i].size()<s[a].size())a=i;for(auto key:s[a]){bool ok=true;for(int i=0;i<5;i++)if(!s[i].count(key)){ok=false;break;}if(ok){full++;if(full<=10)cout<<"SURV k="<<k<<" mask="<<c.mask<<" light="<<c.light[0]<<","<<c.light[1]<<","<<c.light[2]<<" key="<<key<<"\n";}}}cout<<"TOTAL k="<<k<<" candidates="<<C.size()<<" lowkeys="<<lookup.size()<<" raw="<<raw<<" passed="<<passed<<" linefree="<<lf<<" inserted="<<inserted<<" survivors="<<full<<endl;
 }
}
