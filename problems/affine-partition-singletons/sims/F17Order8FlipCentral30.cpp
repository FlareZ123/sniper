#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=17,F=32;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
using Vec=array<uint8_t,F>;
int main(){for(int k:{1,3,5,7}){vector<pair<int,int>> M;for(int e=1;e<=12;e++)for(int j=0;j<=e;j++)if((e-j+k*j)%8==0)M.push_back({e-j,j});assert(M.size()<=F);
 int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=36;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<8;h++){int a=mod(x*powm(9,h)),b=mod(y*powm(9,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==36);
 // No full line through origin is possible (origin absent); test every other line.
 vector<uint64_t> rows;for(int d=0;d<=17;d++)for(int z=1;z<P;z++){uint64_t m=0;for(int t=0;t<P;t++){int x=d==17?z:t,y=d==17?t:mod(d*t+z);int j=oid[x][y];assert(j<36);m|=1ull<<j;}rows.push_back(m);}Vec val[36]{};for(int i=0;i<36;i++)for(int f=0;f<(int)M.size();f++)val[i][f]=mod(powm(reps[i][0],M[f].first)*powm(reps[i][1],M[f].second));
 uint64_t raw=0,mom=0,lf=0;for(int a=0;a<36;a++)for(int b=a+1;b<36;b++)for(int c=b+1;c<36;c++)for(int d=c+1;d<36;d++)for(int e=d+1;e<36;e++)for(int f=e+1;f<36;f++)for(int g=f+1;g<36;g++){raw++;bool ok=true;for(int j=0;j<(int)M.size();j++)if((val[a][j]+val[b][j]+val[c][j]+val[d][j]+val[e][j]+val[f][j]+val[g][j])%P){ok=false;break;}if(!ok)continue;mom++;uint64_t mask=0;for(int j:{a,b,c,d,e,f,g})mask|=1ull<<j;for(auto row:rows)if((mask&row)==row){ok=false;break;}if(ok){lf++;if(lf<=5){cout<<"survivor "<<k<<" ";for(int j:{a,b,c,d,e,f,g})cout<<reps[j][0]<<","<<reps[j][1]<<" ";cout<<"\n";}}}
 cout<<"k="<<k<<" raw="<<raw<<" moments="<<mom<<" linefree="<<lf<<" features="<<M.size()<<endl;
}}
