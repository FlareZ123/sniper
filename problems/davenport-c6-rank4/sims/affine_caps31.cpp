#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Vec=array<int,4>;
Vec vec[625]; int proj[156][625]; int inv[5]={0,1,3,2,4};
int rankv(const vector<int>& ids, bool augmented=false){
 int a[8][5]={},n=ids.size(),d=4+augmented,r=0;
 for(int i=0;i<n;++i){for(int j=0;j<4;++j)a[i][j]=vec[ids[i]][j];if(augmented)a[i][4]=1;}
 for(int j=0;j<d&&r<n;++j){int k=r;while(k<n&&!a[k][j])++k;if(k==n)continue;for(int l=0;l<d;++l)swap(a[k][l],a[r][l]);int s=inv[a[r][j]];for(int l=j;l<d;++l)a[r][l]=a[r][l]*s%5;for(int i=r+1;i<n;++i){int t=a[i][j];for(int l=j;l<d;++l)a[i][l]=(a[i][l]-t*a[r][l]+25)%5;}++r;}
 return r;
}
int score(int m,const vector<int>& a,int mask){
 int ans=0;
 for(int l=0;l<156;++l){int c[5]={};for(int i=0;i<(int)a.size();++i)c[proj[l][a[i]]]+=1+((mask>>i)&1);int M=*max_element(c+1,c+5);ans+=4*max(0,M-m-1)-(c[0]>0&&M<=m);}
 return ans;
}
bool allowed_add(int v,const vector<int>& a){for(int i=0;i<(int)a.size();++i)for(int j=0;j<i;++j)if(rankv({v,a[i],a[j]})<3)return false;return true;}
bool small_hull(int m,const vector<int>& a){
 int n=a.size();for(int mask=1;mask<(1<<n);++mask){if(__builtin_popcount((unsigned)mask)>m+2)continue;vector<int>b;for(int i=0;i<n;++i)if(mask>>i&1)b.push_back(a[i]);if(rankv(b)!=rankv(b,true))return false;}return true;
}
long long tested=0;int best=-1000000;vector<int>witness;int wmask=0;
void rec(int m,int e,int target,const vector<int>& pool,int k,vector<int>&a,bool automatic_hull){
 if((int)a.size()==target){if(!automatic_hull&&!small_hull(m,a))return;++tested;
  for(int mask=0;mask<(1<<target);++mask)if(__builtin_popcount((unsigned)mask)==e){int s=score(m,a,mask);if(s>best){best=s;witness=a;wmask=mask;}}
  return;
 }
 for(int j=k;j<(int)pool.size();++j){int v=pool[j];if(!allowed_add(v,a))continue;a.push_back(v);rec(m,e,target,pool,j+1,a,automatic_hull);a.pop_back();}
}
int main(){
 for(int x=0;x<625;++x){int a=x;for(int j=0;j<4;++j){vec[x][j]=a%5;a/=5;}}
 int l=0;for(int x=1;x<625;++x){int first=0;while(!vec[x][first])++first;if(vec[x][first]!=1)continue;for(int v=0;v<625;++v){int s=0;for(int j=0;j<4;++j)s+=vec[x][j]*vec[v][j];proj[l][v]=s%5;}++l;}assert(l==156);
 const long long counts[]={341,14,1,121218,4699,136,14,4699,136};
 const int maxima[]={-61,-11,59,-71,-46,-9,25,-17,5};
 int row=0;
 for(int m=2;m<=4;++m)for(int e=(m==4?3:0);e<=m;++e){int target=2*m+1-e;best=-1000000;tested=0;
  for(int r=3;r<=4&&r<=target;++r){if(r==3&&target>6)continue;
   vector<int>a;for(int j=0,p=1;j<r;++j,p*=5)a.push_back(p);
   bool automatic_hull=(m>=3||r==3||target<=4);
   vector<int>pool;for(int v=1;v<625;++v){int s=0;bool ok=true;for(int j=0;j<4;++j){if(j>=r&&vec[v][j])ok=false;s+=vec[v][j];}if(automatic_hull&&s%5!=1)ok=false;if(ok&&find(a.begin(),a.end(),v)==a.end())pool.push_back(v);}
   rec(m,e,target,pool,0,a,automatic_hull);
  }
  cout<<"m="<<m<<" E="<<e<<" supports="<<tested<<" max_score="<<best<<" witness=";for(int v:witness)cout<<v<<",";cout<<" weightmask="<<wmask<<endl;
  assert(tested==counts[row]&&best==maxima[row]);++row;
 }
 assert(row==9);
}
