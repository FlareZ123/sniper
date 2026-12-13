#include "profile_screen122.hpp"
int main(int argc,char**argv){prep();prepare_screen();array<P,4> q={P{1,0,0},{0,1,0},{0,0,1},{1,1,1}};vector<P> pts;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)pts.push_back(norm(cross(q[i],q[j])));assert(set<P>(pts.begin(),pts.end()).size()==6);
 vector<int> interior[4];for(int i=0;i<4;i++){for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++){P p{a,b,c};if(p==P{0,0,0}||norm(p)!=p||dot(q[i],p))continue;int n=0;for(auto u:q)n+=dot(u,p)==0;if(n==1){interior[i].push_back(pts.size());pts.push_back(p);}}assert(interior[i].size()==15);}
 assert(pts.size()==66);vector<array<int,2>> pairs[4];for(int i=0;i<4;i++)for(int a=0;a<15;a++)for(int b=a+1;b<15;b++)pairs[i].push_back({interior[i][a],interior[i][b]});
 vector<int> first;Mask K=(1u<<0)|(1u<<16)|(1u<<17);vector<Perm> stab;for(auto p:perms)if(permute(K,p)==K)stab.push_back(p);assert(stab.size()==6);
 for(int k=0;k<105;k++){auto p=pairs[0][k];auto t=[&](int a){assert(pts[a][0]==0&&pts[a][1]);return m(pts[a][2]*iv[pts[a][1]]);};Mask s=(1u<<t(p[0]))|(1u<<t(p[1]));bool ok=true;for(auto p:stab)if(permute(s,p)<s)ok=false;if(ok)first.push_back(k);}
 int D[66][66]{};uint64_t B[66]{},C[66][4][105]{};for(int a=0;a<66;a++)for(int b=0;b<66;b++)if(a!=b)D[a][b]=slope(quotient(pts[a],pts[b]));for(int a=0;a<66;a++){for(int b=0;b<6;b++)if(a!=b)B[a]+=1ull<<(3*D[a][b]);for(int i=0;i<4;i++)for(int k=0;k<105;k++)for(int b:pairs[i][k])if(a!=b)C[a][i][k]+=1ull<<(3*D[a][b]);}
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):first.size();cerr<<"first="<<first.size()<<" range="<<start<<":"<<end<<'\n';uint64_t tested=0,stars=0,arc=0;
 for(int i=start;i<end;i++){int k[4]={first[i]};for(k[1]=0;k[1]<105;k[1]++)for(k[2]=0;k[2]<105;k[2]++)for(k[3]=0;k[3]<105;k[3]++){
  tested++;int ids[14]={0,1,2,3,4,5};for(int j=0;j<4;j++)for(int a=0;a<2;a++)ids[6+2*j+a]=pairs[j][k[j]][a];array<const View*,14> v{};bool ok=true;for(int j=6;j<14;j++){int a=ids[j];uint64_t c=B[a];for(int l=0;l<4;l++)c+=C[a][l][k[l]];auto &w=lookup(c);assert(w.c<=10);if(!w.allowed){ok=false;break;}v[j]=&w;}if(!ok)continue;stars++;
  int ds[14][14]{};for(int j=6;j<14;j++)for(int l=6;l<14;l++)if(j!=l)ds[j][l]=D[ids[j]][ids[l]];if(!arc_screen(v,ds))continue;arc++;
  for(int j=0;j<14;j++)cout<<pts[ids[j]][0]<<' '<<pts[ids[j]][1]<<' '<<pts[ids[j]][2]<<(j==13?'\n':' ');
 }cerr<<"i="<<i<<" tested="<<tested<<" stars="<<stars<<" arc="<<arc<<" cache="<<viewcache.size()<<'\n';}
}
