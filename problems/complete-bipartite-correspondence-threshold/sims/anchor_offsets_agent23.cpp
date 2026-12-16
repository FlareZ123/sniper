#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint16_t;
using Wide=__uint128_t;
int Hn,H[36][36],A[20],I[16],D[36][4],R[36][36],M[576][36],Q[36][16];
int c[36],act[36];vector<int> occupied;
struct Option{Mask offsets;array<Mask,36> u;array<int,36> type;};
vector<Option> options[36];
struct Table{vector<int> var;vector<Wide> rows;};
Table tables[36];
using Domain=array<vector<int>,36>;
long long nodes=0,localnodes=0,propagations=0;
int pc(Mask x){return __builtin_popcount((unsigned)x);}
void maketable(int y,vector<vector<Mask>>&types,int j,Mask u,Wide row){
 if(j==(int)types.size()){if(u==65535)tables[y].rows.push_back(row);return;}
 for(int k=0;k<(int)types[j].size();k++){
  Mask v=types[j][k];if(act[y]==4&&(u&v))continue;
  maketable(y,types,j+1,u|v,row|(Wide(1)<<(16*j+k)));
 }
}
bool solve(Domain d){
 ++nodes;++localnodes;
 bool change;
 do{
  change=false;
  for(int y=0;y<36;y++){
   auto&t=tables[y];
   if(act[y]<=7){
    Wide allowed=0,support=0;
    for(int j=0;j<(int)t.var.size();j++)for(int k:d[t.var[j]])allowed|=Wide(1)<<(16*j+options[t.var[j]][k].type[y]);
    for(Wide row:t.rows)if((row&allowed)==row)support|=row;
    if(!support)return false;
    for(int j=0;j<(int)t.var.size();j++){
     int i=t.var[j];auto&v=d[i];size_t old=v.size();
     v.erase(remove_if(v.begin(),v.end(),[&](int k){return !(support&(Wide(1)<<(16*j+options[i][k].type[y])));}),v.end());
     if(v.empty())return false;change|=v.size()!=old;
    }
   }else{
    // Any point not coverable by any variable rules out the node. Unique-provider points are forced.
    Mask seen=0,multiple=0;array<Mask,36> unions{};
    for(int i:t.var){Mask u=0;for(int k:d[i])u|=options[i][k].u[y];unions[i]=u;multiple|=seen&u;seen|=u;}
    if(seen!=65535)return false;
    for(int i:t.var){Mask need=unions[i]&~multiple;if(!need)continue;auto&v=d[i];size_t old=v.size();
     v.erase(remove_if(v.begin(),v.end(),[&](int k){return (options[i][k].u[y]&need)!=need;}),v.end());
     if(v.empty())return false;change|=v.size()!=old;
    }
   }
   ++propagations;
  }
 }while(change);
 int best=-1;
 for(int i:occupied)if(d[i].size()>1&&(best<0||d[i].size()<d[best].size()))best=i;
 if(best<0){for(int y=0;y<36;y++){Mask u=0;for(int i:occupied)u|=options[i][d[i][0]].u[y];if(u!=65535)return false;}return true;}
 for(int k:d[best]){Domain e=d;e[best]={k};if(solve(move(e)))return true;}
 return false;
}
int main(int argc,char**argv){assert(argc==2);cin>>Hn;for(int h=0;h<Hn;h++)for(int&i:H[h])cin>>i;for(int&i:A)cin>>i;for(int&i:I)cin>>i;for(auto&r:D)for(int&i:r)cin>>i;for(auto&r:R)for(int&i:r)cin>>i;for(auto&r:M)for(int&i:r)cin>>i;for(auto&r:Q)for(int&i:r)cin>>i;assert(cin);
 ifstream in(argv[1]);int total=0;long long peak=0;long long rows=0;
 while(in>>c[0]){
  for(int i=1;i<36;i++)in>>c[i];assert(in);
  occupied.clear();for(int i=0;i<36;i++)if(c[i])occupied.push_back(i);
  for(int y=0;y<36;y++){act[y]=0;tables[y]={};for(int i:occupied)if(M[Q[i][0]][y]){act[y]+=c[i];tables[y].var.push_back(i);}assert(act[y]>=4);}
  Domain dom;
  bool skip=false;
  for(int i:occupied){options[i].clear();
   for(int s=1;s<65536;s++)if(pc(s)==c[i]&&(i!=occupied[0]||(s&1))){
    Option o{};o.offsets=s;bool ok=true;
    for(int j=0;j<16&&ok;j++)if(s>>j&1)for(int y=0;y<36;y++){
     Mask m=M[Q[i][j]][y];if(act[y]==4&&(o.u[y]&m)){ok=false;break;}o.u[y]|=m;
    }
    if(ok){dom[i].push_back(options[i].size());options[i].push_back(o);}
   }
   if(dom[i].empty())skip=true;
  }
  if(!skip){
   for(int y=0;y<36;y++)if(act[y]<=7){
    vector<vector<Mask>> types;
    for(int i:tables[y].var){vector<Mask> t;for(auto&o:options[i])t.push_back(o.u[y]);sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());assert(t.size()<=16);for(auto&o:options[i])o.type[y]=lower_bound(t.begin(),t.end(),o.u[y])-t.begin();types.push_back(move(t));}
    assert(types.size()<=7);maketable(y,types,0,0,0);rows+=tables[y].rows.size();
    if(tables[y].rows.empty()){skip=true;break;}
   }
  }
  localnodes=0;
  if(!skip&&solve(move(dom))){cerr<<"FOUND "<<total<<endl;return 1;}
  peak=max(peak,localnodes);++total;if(total%100==0)cerr<<total<<" nodes "<<nodes<<" peak "<<peak<<endl;
 }
 cout<<"profiles "<<total<<" nodes "<<nodes<<" peak "<<peak<<" rows "<<rows<<" propagation visits "<<propagations<<endl;assert(total==1225);
}
