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
int main(){for(int k:{1,3}){vector<pair<int,int>> M;for(int e=1;e<=9;e++)for(int j=0;j<=e;j++)if((e-j+k*j)%4==0)M.push_back({e-j,j});assert(M.size()<=F);vector<array<int,3>> rel;for(int a=0;a<(int)M.size();a++)for(int b=a;b<(int)M.size();b++){auto[i,j]=M[a];auto[u,v]=M[b];if(i+j+u+v>9)continue;int c=find(M.begin(),M.end(),make_pair(i+u,j+v))-M.begin();assert(c<(int)M.size());rel.push_back({a,b,c});}
 int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 vector<array<uint64_t,2>> rows;for(int d=0;d<=17;d++){array<uint64_t,2> m{};for(int t=1;t<P;t++){int j=oid[d==17?0:t][d==17?t:mod(d*t)];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}Vec val[72]{};for(int i=0;i<72;i++)for(int f=0;f<(int)M.size();f++)val[i][f]=mod(powm(reps[i][0],M[f].first)*powm(reps[i][1],M[f].second));
 uint64_t raw=0,products=0,linefree=0;for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++)for(int e=d+1;e<72;e++){raw++;int S[F];for(int f=0;f<(int)M.size();f++)S[f]=(val[a][f]+val[b][f]+val[c][f]+val[d][f]+val[e][f])%P;bool ok=true;for(auto [i,j,z]:rel)if(mod(S[i]*S[j]-S[z])){ok=false;break;}if(!ok)continue;products++;array<uint64_t,2> m{};for(int j:{a,b,c,d,e})m[j/64]|=1ull<<(j%64);for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(!ok)continue;linefree++;if(linefree<=10){cout<<"survivor "<<k<<" ";for(int j:{a,b,c,d,e})cout<<reps[j][0]<<","<<reps[j][1]<<" ";cout<<"\n";}}
 cout<<"k="<<k<<" raw="<<raw<<" products="<<products<<" linefree="<<linefree<<" features="<<M.size()<<" relations="<<rel.size()<<endl;
}}
