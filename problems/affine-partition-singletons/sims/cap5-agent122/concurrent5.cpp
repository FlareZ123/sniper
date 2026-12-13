#include "profile_screen122.hpp"
vector<Mask> sets(int k){vector<Mask> v;for(Mask s=0;s<(1u<<17);s++)if(__builtin_popcount(s)==k)v.push_back(s);return v;}
Mask act(Mask s,int a,int b){Mask t=0;while(s){int x=__builtin_ctz(s);s&=s-1;t|=1u<<m(a*x+b);}return t;}
vector<Mask> reps(int k){vector<Mask> v;for(auto s:sets(k)){bool ok=true;for(int a=1;a<17&&ok;a++)for(int b=0;b<17;b++)if(act(s,a,b)<s){ok=false;break;}if(ok)v.push_back(s);}return v;}
vector<int> unpack(Mask s){vector<int> v;while(s){v.push_back(__builtin_ctz(s));s&=s-1;}return v;}
uint64_t spread(Mask s){uint64_t o=0;while(s){int x=__builtin_ctz(s);s&=s-1;o|=1ull<<(3*x);}return o;}
int main(int argc,char**argv){prep();prepare_screen();auto X=reps(3),Y=reps(4),S=sets(4);int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):X.size()*Y.size();cerr<<"X="<<X.size()<<" Y="<<Y.size()<<" cases="<<start<<":"<<end<<'\n';uint64_t tested=0,passR=0,passstars=0,passarc=0,good=0;
 vector<array<int,4>> sites;for(auto s:S){auto v=unpack(s);sites.push_back({v[0],v[1],v[2],v[3]});}
 unordered_map<Mask,int> ix;for(int i=0;i<(int)S.size();i++)ix[S[i]]=i;
 // Slopes of each other column's height mask, for fixed center y and dx.
 static uint64_t sl[17][17][2380];for(int dx=1;dx<17;dx++)for(int y=0;y<17;y++)for(int k=0;k<(int)S.size();k++)sl[dx][y][k]=spread(act(S[k],iv[dx],m(-y*iv[dx])));
 for(int a=start;a<end;a++){
  auto x=unpack(X[a/Y.size()]);int s0=ix.at(Y[a%Y.size()]);int dx[3][3]{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)dx[i][j]=m(x[j]-x[i]);
  for(int s1=0;s1<(int)S.size();s1++)for(int s2=0;s2<(int)S.size();s2++){
   tested++;int ss[3]={s0,s1,s2};uint64_t rc=spread(S[s0])+spread(S[s1])+spread(S[s2])+(1ull<<51);auto &R=lookup(rc);if(!R.allowed)continue;passR++;
   array<const View*,14> v{};v[13]=&R;bool ok=true;for(int i=0;i<3&&ok;i++)for(int j=0;j<4;j++){
    int y=sites[ss[i]][j],k=(i+1)%3,l=(i+2)%3;uint64_t code=(4ull<<51)+1+sl[dx[i][k]][y][ss[k]]+sl[dx[i][l]][y][ss[l]];auto &V=lookup(code);if(!V.allowed){ok=false;break;}v[4*i+j]=&V;
    if(R.c>=12){int e0=code&7;int bad=V.c-(e0==1);if(bad>8){ok=false;break;}}
   }
   if(!ok)continue;passstars++;
   int D[14][14]{};for(int i=0;i<12;i++){int a=i/4,y=sites[ss[a]][i%4];D[i][12]=17;D[i][13]=0;D[13][i]=y;for(int j=i+1;j<12;j++){int b=j/4,z=sites[ss[b]][j%4];D[i][j]=D[j][i]=a==b?17:m((z-y)*iv[dx[a][b]]);}}D[13][12]=17;
   if(!arc_screen(v,D))continue;passarc++;good+=R.c>=12;cout<<X[a/Y.size()]<<' '<<S[s0]<<' '<<S[s1]<<' '<<S[s2]<<'\n';
  }
  cerr<<"case="<<a<<" tested="<<tested<<" R="<<passR<<" stars="<<passstars<<" arc="<<passarc<<" good="<<good<<" cache="<<viewcache.size()<<'\n';
 }
}
