#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <map>
#include <cstdint>
using namespace std;
constexpr int p=5,q=25,P=q*q;
int add[q][q],mul[q][q],sub[q][q],chi[q],tr[q];
int enc(int a,int b){return (a%p+p)%p+p*((b%p+p)%p);}
int pt(int x,int y){return x+q*y;}
struct DSU{
 int par[q],xr[q];
 DSU(){for(int i=0;i<q;i++)par[i]=i,xr[i]=0;}
 pair<int,int> find(int x){if(par[x]==x)return {x,0};auto [r,v]=find(par[x]);xr[x]^=v;par[x]=r;return {r,xr[x]};}
 bool unite(int a,int b,int z){auto [r,x]=find(a);auto [s,y]=find(b);if(r==s)return (x^y)==z;par[r]=s;xr[r]=x^y^z;return true;}
};
int main(){
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){
  int a=x%p,b=x/p,c=y%p,d=y/p;
  add[x][y]=enc(a+c,b+d);sub[x][y]=enc(a-c,b-d);mul[x][y]=enc(a*c+2*b*d,a*d+b*c);
 }
 fill(chi,chi+q,-1);chi[0]=0;for(int x=1;x<q;x++)chi[mul[x][x]]=1;
 for(int x=0;x<q;x++)tr[x]=2*(x%p)%p;
 int lines[q+1][q][q];for(int d=0;d<=q;d++)for(int c=0;c<q;c++)for(int z=0;z<q;z++)lines[d][c][z]=d==q?pt(c,z):pt(z,add[c][mul[d][z]]);
 long long cases=0,passed=0,tests=0,solutions=0;map<int,long long> byH,byHpass,byHsol;
 for(int B=0;B<q;B++)for(int C=0;C<q;C++){
  if(chi[sub[mul[B][B]][mul[4][C]]]!=-1)continue;
  int norm[P];for(int x=0;x<q;x++)for(int y=0;y<q;y++)norm[pt(x,y)]=add[add[mul[x][x]][mul[B][mul[x][y]]]][mul[C][mul[y][y]]];
  int dirchi[q+1];for(int d=0;d<=q;d++)dirchi[d]=chi[norm[d==q?pt(0,1):pt(1,d)]];
  vector<pair<int,int>> units;vector<array<int,P>> rot;
  for(int u=0;u<q;u++)for(int v=0;v<q;v++)if(norm[pt(u,v)]==1&&(u!=1||v!=0)){
   units.emplace_back(u,v);array<int,P> r;
   for(int x=0;x<q;x++)for(int y=0;y<q;y++)r[pt(x,y)]=pt(sub[mul[u][x]][mul[C][mul[v][y]]],add[mul[v][x]][mul[add[u][mul[B][v]]][y]]);
   rot.push_back(r);
  }
  if(rot.size()!=q){cerr<<"unit count\n";return 1;}
  for(int mask=0;mask<(1<<p);mask++){
   int H=__builtin_popcount((unsigned)mask);bool canon=true;
   for(int j=1;j<p;j++)if((((mask<<j)|(mask>>(p-j)))&((1<<p)-1))<mask)canon=false;
   if(!canon)continue;
   vector<pair<int,int>> R;for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(tr[x]+tr[y]>=p || (tr[x]==0&&(mask>>(x/p)&1)))R.emplace_back(x,y);
   int h=H+p*(p-1)/2;
   if((int)R.size()!=q*h){cerr<<"bad R\n";return 1;}
   int xMax=(H==0||H==p)?p:q;
   for(int ox=0;ox<xMax;ox++)for(int oy=0;oy<p;oy++){
    cases++;byH[H]++;
    int hist[q]={};uint8_t occ[P]={};for(auto [x,y]:R){int z=pt(sub[x][ox],sub[y][oy]);occ[z]=1;hist[norm[z]]++;}
    int epsmask=0;
    for(int eps:{-1,1}){
     bool ok=true;int count=0;
     for(int b=0;b<q;b++){
      int S=0;for(int a=0;a<q;a++)S+=(hist[a]-h)*chi[sub[a][b]];
      int num=h+eps*S;
      if(num%q){ok=false;break;}
      int m=num/q;
      if(m<0||m>2||(b==0&&m>1)||(b!=0&&chi[b]!=-eps&&m!=0)){ok=false;break;}
      count+=m;
     }
     if(ok&&count==h){epsmask|=eps==1?1:2;passed++;byHpass[H]++;}
    }
    if(!epsmask)continue;
    for(size_t ri=0;ri<rot.size();ri++){
     auto &r=rot[ri];uint8_t var[P],off[P];for(int z=0;z<P;z++){off[z]=occ[z];var[z]=(occ[z]==occ[r[z]])?0:norm[z];}
     for(int d=0;d<=q;d++){
      if(!(epsmask&(dirchi[d]==1?1:2)))continue;
      tests++;DSU ds;bool ok=true;
      for(int c=0;c<q&&ok;c++){
       int z0=lines[d][c][0];
       for(int j=1;j<q;j++){
        int z=lines[d][c][j];
        if(!ds.unite(var[z0],var[z],off[z0]^off[z])){ok=false;break;}
       }
      }
      if(ok){solutions++;byHsol[H]++;if(solutions<=20){cout<<"SOLUTION H="<<H<<" mask="<<mask<<" B="<<B<<" C="<<C<<" O="<<ox<<","<<oy<<" eta="<<units[ri].first<<","<<units[ri].second<<" d="<<d<<"\n";}}
     }
    }
   }
  }
 }
 cout<<"cases "<<cases<<" histpasses "<<passed<<" tests "<<tests<<" solutions "<<solutions<<"\n";for(auto [H,n]:byH)cout<<H<<" "<<n<<" "<<byHpass[H]<<" "<<byHsol[H]<<"\n";
}
