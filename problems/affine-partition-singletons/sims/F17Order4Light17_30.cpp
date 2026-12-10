#include <cstdint>
#include <array>
#include <vector>
#include <iostream>
#include <map>
#include <cassert>
using namespace std;
constexpr int P=17;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
using Mask=array<uint64_t,2>;
int main(){for(int k:{1,3}){int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 vector<Mask> rows;for(int d=0;d<=17;d++){Mask m{};for(int t=1;t<P;t++){int j=oid[d==17?0:t][d==17?t:mod(d*t)];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}vector<pair<int,int>> M;for(int e=1;e<=15;e++)for(int j=0;j<=e;j++)if((e-j+k*j)%4==0)M.push_back({e-j,j});int val[72][32]{};for(int a=0;a<72;a++)for(int f=0;f<(int)M.size();f++)val[a][f]=mod(powm(reps[a][0],M[f].first)*powm(reps[a][1],M[f].second));
 map<int,uint64_t> patterns[2];uint64_t total[2]{};uint64_t nz[2][32]{};for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++){Mask m{};for(int j:{a,b,c,d})m[j/64]|=1ull<<(j%64);bool ok=true;for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(!ok)continue;int sums[32]{};for(int f=0;f<(int)M.size();f++)sums[f]=(val[a][f]+val[b][f]+val[c][f]+val[d][f])%P;
 for(int caseid=0;caseid<2;caseid++){int cutoff=caseid?6:5;bool good=true;for(int f=0;f<(int)M.size();f++)if(M[f].first+M[f].second<=cutoff&&sums[f])good=false;if(!good)continue;total[caseid]++;int pat=0;for(int l=1;l<8;l+=2){if(l%4!=k)continue;bool invariant=true;for(int j:{a,b,c,d}){int x=9*reps[j][0]%P,y=powm(9,l)*reps[j][1]%P;int o=oid[x][y];if(!(m[o/64]>>(o%64)&1))invariant=false;}if(invariant)pat|=1<<l;}patterns[caseid][pat]++;for(int f=0;f<(int)M.size();f++)nz[caseid][f]+=sums[f]!=0;}}
 for(int q=0;q<2;q++){cout<<"k="<<k<<" cutoff="<<(q?6:5)<<" total="<<total[q]<<" patterns=";for(auto [a,b]:patterns[q])cout<<a<<":"<<b<<",";cout<<" nz=";for(int f=0;f<(int)M.size();f++)if(nz[q][f])cout<<M[f].first<<":"<<M[f].second<<"="<<nz[q][f]<<",";cout<<endl;}
 }}
