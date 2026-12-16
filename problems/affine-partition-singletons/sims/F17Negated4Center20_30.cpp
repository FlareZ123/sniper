#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=17;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
using Mask=array<uint64_t,2>;
int main(){for(int k:{1,3}){int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;for(int x=0;x<P;x++)oid[x][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=1;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==68);vector<pair<int,int>> M;for(int e=1;e<=4;e++)for(int j=0;j<=e;j++)if((e-j+k*j)%4==0)M.push_back({e-j,j});int val[68][8]{};for(int a=0;a<68;a++)for(int f=0;f<(int)M.size();f++)val[a][f]=mod(powm(reps[a][0],M[f].first)*powm(reps[a][1],M[f].second));
 // Every line other than y=0 which avoids y=0 is horizontal. A full line
 // in H must therefore be an entire horizontal row y=c!=0.
 vector<Mask> rows;for(int c=1;c<P;c++){Mask m{};for(int x=0;x<P;x++){int j=oid[x][c];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}uint64_t raw=0,okmom=0,lf=0;for(int a=0;a<68;a++)for(int b=a+1;b<68;b++)for(int c=b+1;c<68;c++)for(int d=c+1;d<68;d++)for(int e=d+1;e<68;e++){raw++;bool ok=true;for(int f=0;f<(int)M.size();f++)if((val[a][f]+val[b][f]+val[c][f]+val[d][f]+val[e][f])%P){ok=false;break;}if(!ok)continue;okmom++;Mask m{};for(int j:{a,b,c,d,e})m[j/64]|=1ull<<(j%64);for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(ok){lf++;if(lf<=5){cout<<"surv "<<k<<" ";for(int j:{a,b,c,d,e})cout<<reps[j][0]<<":"<<reps[j][1]<<",";cout<<"\n";}}}cout<<"k="<<k<<" raw="<<raw<<" moments="<<okmom<<" linefree="<<lf<<endl;}}
