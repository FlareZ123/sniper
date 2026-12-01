// Exhaustive exact residue search for the three private-neighborhood templates.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using R=array<int64_t,4>;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R mx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R rems[9][40],diffs[256][40],sum;
int h[256],baseh[256],mult[256]; int64_t choose[10][10]; vector<int> sup[256];
vector<array<int,256>> perms;
vector<int> chosen,allowed;
uint64_t nodes[30],leaves=0,zeros=0,valid=0,padicprunes=0;
int target,pattern,baseN,firstlo=0,firsthi=256;
void adjust(int mask,int delta){mult[mask]+=delta; for(int t:sup[mask]){int k=h[t];if(delta>0){sum=sum+diffs[t][k];h[t]++;}else{h[t]--;sum=sum-diffs[t][k-1];}}}
bool genuine(){for(int s=1;s<256;s++)if(target-h[255^s]<__builtin_popcount((unsigned)s)+1)return false;return true;}
bool lowdiv(int maxj){
 __int128 q[40]={},b[40]={};
 for(int t=0;t<256;t++){
  int k=h[t];if(k>maxj)continue;int j=8-__builtin_popcount((unsigned)t);
  for(int z=0;z<=j&&k+z<=maxj;z++)b[k+z]+=((j-z)&1?-1:1)*choose[j][z];
 }
 for(int j=0;j<=maxj;j++){
  __int128 a=b[j]+(j>=1?10*q[j-1]:0)-(j>=2?9*q[j-2]:0)+(j>=3?4*q[j-3]:0)-(j>=4?q[j-4]:0);
  if(a%5)return false;q[j]=a/5;
 }
 return true;
}
void found(){zeros++;if(genuine()){valid++;cout<<"WITNESS";for(int m=1;m<256;m++)if(mult[m])cout<<' '<<m<<':'<<mult[m];cout<<endl;}else {cout<<"invalid residue zero";for(int m:chosen)cout<<' '<<m;cout<<endl;}}
void dfs(int left,int start,const vector<int>& group){nodes[chosen.size()]++;if(!left){leaves++;if(sum==R{})found();return;}
 int last=-1;
 for(int j=start;j<(int)allowed.size();j++){
  int m=allowed[j];if(chosen.empty()&&(m<firstlo||m>=firsthi))continue;
  if(baseh[m]!=last){last=baseh[m];if(!lowdiv(last-1)){padicprunes++;break;}}
  bool rep=true;for(int p:group)if(perms[p][m]<m){rep=false;break;}if(!rep)continue;
  if(left==1){
   leaves++;nodes[chosen.size()+1]++;int64_t a=sum[0];for(int t:sup[m])a+=diffs[t][h[t]][0];if(a)continue;
   R r=sum;for(int t:sup[m])r=r+diffs[t][h[t]];if(r==R{}){adjust(m,1);chosen.push_back(m);found();chosen.pop_back();adjust(m,-1);}continue;
  }
  vector<int> stab;for(int p:group)if(perms[p][m]==m)stab.push_back(p);
  adjust(m,1);chosen.push_back(m);dfs(left-1,j,stab);chosen.pop_back();adjust(m,-1);
 }
}
void permutation(vector<int> p){array<int,256>q{};for(int m=0;m<256;m++)for(int i=0;i<8;i++)if(m&(1<<i))q[m]|=1<<p[i];perms.push_back(q);}
int main(int argc,char**argv){pattern=argc>1?atoi(argv[1]):7;target=argc>2?atoi(argv[2]):15;assert(pattern==7||pattern==6||pattern==-6);baseN=pattern==-6?16:11;assert(target>=baseN&&target<=27);if(argc>3)firstlo=atoi(argv[3]);if(argc>4)firsthi=atoi(argv[4]);
 for(int j=0;j<=8;j++){R a={1,0,0,0};for(int i=0;i<j;i++)a=mx(a);for(int k=0;k<40;k++){for(auto z:a)assert(z>=-1000000000000LL&&z<=1000000000000LL);rems[j][k]=a;a=a+mx(a);}}
 for(int t=0;t<256;t++){int j=8-__builtin_popcount((unsigned)t);sum=sum+rems[j][0];for(int k=0;k<39;k++)diffs[t][k]=rems[j][k+1]-rems[j][k];for(int m=1;m<256;m++)if((t&m)==m)sup[m].push_back(t);}
 bool banned[256]={};
 if(pattern==7){
  // Vertex 0 free, 1..4 distinguished, 5..7 other forced.
  banned[1]=true;for(int f=1;f<=7;f++)adjust(1<<f,1);for(int f=1;f<=4;f++){adjust(1|(1<<f),1);banned[1<<f]=true;}
  vector<int>a={1,2,3,4};do{vector<int>b={5,6,7};do{permutation({0,a[0],a[1],a[2],a[3],b[0],b[1],b[2]});}while(next_permutation(b.begin(),b.end()));}while(next_permutation(a.begin(),a.end()));assert(perms.size()==144);
 }else{
  // Free 0,1; distinguished 2..6; other forced 7.
  banned[1]=banned[2]=banned[3]=true;for(int f=2;f<=7;f++)adjust(1<<f,1);
  for(int f=2;f<=6;f++){banned[1<<f]=true;if(pattern==6){adjust(3|(1<<f),1);banned[1|(1<<f)]=banned[2|(1<<f)]=true;}else{adjust(1|(1<<f),1);adjust(2|(1<<f),1);}}
  vector<int>a={2,3,4,5,6};do{for(int j=0;j<2;j++)permutation({j,1-j,a[0],a[1],a[2],a[3],a[4],7});}while(next_permutation(a.begin(),a.end()));assert(perms.size()==240);
 }
 for(int m=1;m<256;m++)if(!banned[m])allowed.push_back(m);
 for(int i=0;i<256;i++)baseh[i]=h[i];sort(allowed.begin(),allowed.end(),[](int a,int b){return baseh[a]!=baseh[b]?baseh[a]<baseh[b]:a<b;});
 for(int i=0;i<10;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
 vector<int>group(perms.size());iota(group.begin(),group.end(),0);
 dfs(target-baseN,0,group);cout<<"pattern="<<pattern<<" N="<<target<<" range="<<firstlo<<':'<<firsthi<<" nodes";for(int i=0;i<=target-baseN;i++)cout<<' '<<nodes[i];cout<<" leaves="<<leaves<<" zero="<<zeros<<" valid="<<valid<<" padic-prunes="<<padicprunes<<endl;
}
