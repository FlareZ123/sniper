#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
using A9=array<int,9>;using A4=array<int,4>;using A6=array<int,6>;
const int B=5,N=625;
int mapidx[6][4];
vector<array<int,2>> gaps;
U packed[3][N][4][20];
bool valid[3][N][4][20];
int encode(A4 s){int z=0;for(int x:s)z=z*5+x+1;return z;}
A4 decode(int z){A4 s;for(int i=3;i>=0;i--){s[i]=z%5-1;z/=5;}return s;}
void comps(int n,int k,vector<vector<int>>& out,vector<int> v={}){if(k==1){v.push_back(n);out.push_back(v);return;}for(int i=0;i<=n;i++){v.push_back(i);comps(n-i,k-1,out,v);v.pop_back();}}
int main(){
 vector<array<int,3>> ch;for(int r=0;r<3;r++){array<int,3>s={0,1,2};do{if(s[r]==1)ch.push_back(s);}while(next_permutation(s.begin(),s.end()));}
 for(int i=0;i<6;i++)for(int j=0;j<4;j++){vector<int> t(ch[i].begin(),ch[i].end());t.insert(t.begin()+j,3);int pos[4];for(int k=0;k<4;k++)pos[t[k]]=k;int u=pos[0],v=pos[3];int c=(pos[2]>min(u,v))+(pos[2]>max(u,v));int p=(pos[1]>min(u,v))+(pos[1]>max(u,v));mapidx[i][j]=(u>v)*9+3*c+p;}
 // Gap counts for retained m=2..4; m=1 is built into cs.
 for(int t=1;t<=3;t++)for(int l=0;l<=t;l++)gaps.push_back({l,t-l});
 vector<U> want;for(auto g:gaps){int m=1+g[0]+g[1];U h=0;for(int i=0;i<=m;i++)for(int j=0;j<=m+1;j++)h+=U(1)<<(5*(i+j));want.push_back(h);}
 for(int r=1;r<=3;r++)for(int z=0;z<N;z++)for(int c=0;c<=3;c++)for(int h=0;h<(int)gaps.size();h++){
  auto g=gaps[h];int m=1+g[0]+g[1];auto s=decode(z);vector<vector<int>> L,H;comps(g[0],r,L);comps(g[1],4-r,H);U val=0;bool ok=true;
  for(auto& x:L)for(auto& y:H){int v=c;for(int j=0;j<r;j++)v+=s[j]*x[j];for(int j=r;j<4;j++)v+=s[j]*y[j-r];if(v<0||v>2*m+1){ok=false;continue;}val+=U(1)<<(5*v);}
  packed[r-1][z][c][h]=val;valid[r-1][z][c][h]=ok;
 }
 vector<A9> mats;for(int a=-1;a<=3;a++)for(int b=-1;b<=3;b++)for(int c=-1;c<=3;c++)for(int d=-1;d<=3;d++)for(int e=-1;e<=3;e++){
 A9 v={a,b,c,d,d+b-a,d+c-a,e,e+b-a,e+c-a};if(*min_element(v.begin(),v.end())>=-1&&*max_element(v.begin(),v.end())<=3)mats.push_back(v);}
 assert(mats.size()==1001);
 vector<A6> constants;A6 cs={0,1,1,2,2,3};do{constants.push_back(cs);}while(next_permutation(cs.begin(),cs.end()));assert(constants.size()==180);
 long long count3=0,count4=0,count2=0,passed4butnot5=0;bool example=false, ex3=false;long long good5=0;
 for(auto& a:mats)for(auto& b:mats){array<int,18> v;copy(a.begin(),a.end(),v.begin());copy(b.begin(),b.end(),v.begin()+9);int zz[6];A4 ss[6];for(int i=0;i<6;i++){for(int j=0;j<4;j++)ss[i][j]=v[mapidx[i][j]];zz[i]=encode(ss[i]);}
  for(auto& cs:constants){int h=0;for(;h<(int)gaps.size();h++){U sum=0;bool ok=true;for(int i=0;i<6;i++){if(!valid[i/2][zz[i]][cs[i]][h]){ok=false;break;}sum+=packed[i/2][zz[i]][cs[i]][h];}if(!ok||sum!=want[h])break;}
   if(h>=2)count2++;if(h>=2&&h<5&&!ex3){ex3=true;cout<<"first false at m=3: constants ";for(int c:cs)cout<<c<<' ';cout<<" slopes ";for(auto s:ss){cout<<'[';for(int x:s)cout<<x<<' ';cout<<']';}cout<<" failed gap "<<gaps[h][0]<<','<<gaps[h][1]<<'\n';}if(h>=5)count3++;if(h!=(int)gaps.size())continue;count4++;
   bool ok5=true;for(int l=0;l<=4;l++){int m=5;vector<int> hst(12),target(12);for(int i=0;i<=m;i++)for(int j=0;j<=m+1;j++)target[i+j]++;
    for(int i=0;i<6;i++){int r=i/2+1;vector<vector<int>> L,H;comps(l,r,L);comps(4-l,4-r,H);for(auto& x:L)for(auto& y:H){int score=cs[i];for(int j=0;j<r;j++)score+=ss[i][j]*x[j];for(int j=r;j<4;j++)score+=ss[i][j]*y[j-r];if(score<0||score>=12){ok5=false;continue;}hst[score]++;}}
    if(hst!=target)ok5=false;
   }
   if(ok5)good5++;else{passed4butnot5++;if(!example){example=true;cout<<"first false at m=5: constants ";for(int c:cs)cout<<c<<' ';cout<<" slopes ";for(auto s:ss){cout<<'[';for(int x:s)cout<<x<<' ';cout<<']';}cout<<'\n';}}
  }
 }
 assert(count2==9922&&count3==240&&count4==240&&good5==240&&passed4butnot5==0&&ex3);
 cout<<"restricted slope range [-1,3] through m=2: "<<count2<<"; all through m=3: "<<count3<<"; all through m=4: "<<count4<<"; all through m=5: "<<good5<<"; false at m=5: "<<passed4butnot5<<'\n';
}
