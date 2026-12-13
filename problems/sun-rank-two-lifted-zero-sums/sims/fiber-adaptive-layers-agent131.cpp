#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
#include <set>
#include <sstream>
#include <cstring>
#include <cstdint>
using namespace std;
constexpr int P=11,H=10,ST=P*P*P;
using A=array<int,P>;
struct O{int a,b,k,q;};
vector<O> opts[P+1][P+1][P];
int ix(int a,int b,int k){return (a*P+b)*P+k;}
void init(){
 vector<O> pool[P+1];for(int s=0;s<=P;s++)for(int a=0;a<=s;a++)if(a!=1)for(int b=0;b<=s-a;b++)if(b!=1)
 for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++)if(ra+rb<=H)pool[s].push_back({min(H,ra*(a-ra)),min(H,rb*(b-rb)),ra+rb,s-a-b});
 for(int s=0;s<=P;s++)for(int d=0;d<=P;d++){
 int best[ST];fill(best,best+ST,-1);
 for(auto a:pool[s])for(auto b:pool[d])if(a.k+b.k<=H){int id=ix(min(H,a.a+b.a),min(H,a.b+b.b),a.k+b.k);best[id]=max(best[id],a.q+b.q);}
 for(int z=0;z<=H;z++)for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H-z;k++)if(best[ix(a,b,k)]>=0){int q=min(z,best[ix(a,b,k)]);bool dom=false;
 for(int x=a;x<=H&&!dom;x++)for(int y=b;y<=H;y++)if((x!=a||y!=b)&&best[ix(x,y,k)]>=q)dom=true;
 if(!dom)opts[s][d][z].push_back({a,b,k,q});}
 }
}
bool exact(A s,A d){for(int z=H-2;z>=1;z--){int K=H-z;int8_t old[ST],next[ST];memset(old,-1,sizeof old);old[0]=0;
 for(int j=0;j<P;j++){if(!s[j]&&!d[j])continue;memset(next,-1,sizeof next);for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=K;k++)if(old[ix(a,b,k)]>=0){int v=old[ix(a,b,k)];for(auto o:opts[s[j]][d[j]][z])if(k+o.k<=K){int id=ix(min(H,a+o.a),min(H,b+o.b),k+o.k);next[id]=max<int>(next[id],min(H,v+(j?o.q:0)));}}memcpy(old,next,sizeof old);}
 for(int k=2;k<=K;k++)if(old[ix(H,H,k)]>=H)return true;
 }return false;}
bool greedy(A s,A d){for(int mode=0;mode<3;mode++){
 A a=s,b=d;int K=0;bool ok=true;for(int side=0;side<2;side++){
 int E=0;while(E<H){int best=-1,J=-1,R=0,L=-1,NN=0;for(int j=0;j<P;j++)for(int l=0;l<2;l++){
 int n=l?b[j]:a[j];for(int r=1;r<n;r++)for(int t=r+1;t<=n;t++)if(K+r<=H-1){int e=min(H-E,r*(t-r));int score=mode==0?100*e-25*r-3*t:mode==1?100*e-60*r-2*t:100*e-15*r-10*t;
 if(score>best){best=score;J=j;R=r;L=l;NN=t;}}}
 if(J<0){ok=false;break;}E+=R*(NN-R);K+=R;(L?b[J]:a[J])-=NN;}
 if(!ok)break;}
 if(ok){int z=H-K,Q=0;for(int j=1;j<P;j++)Q+=min(z,a[j]+b[j]);if(Q>=H)return true;}
 }return false;}
bool test(A s,A d){auto check=[&](A a,A b){return greedy(a,b)||exact(a,b);};
 if(s[0]){s[0]--;if(check(s,d))return true;s[0]++;}if(d[0]){d[0]--;if(check(s,d))return true;d[0]++;}
 set<pair<int,int>>seen;for(int j=0;j<P;j++)if(j==0||seen.insert({s[j],d[j]}).second){if(s[j]>=2){s[j]-=2;if(check(s,d))return true;s[j]+=2;}if(d[j]>=2&&d[j]!=s[j]){d[j]-=2;if(check(s,d))return true;d[j]+=2;}}return false;}
long long tested=0,failed=0;A n,s,d;
void rec(int j,int rem){if(j==P){if(rem)return;++tested;if(!test(s,d)){++failed;for(int x:s)cout<<x<<",";cout<<";";for(int x:d)cout<<x<<",";cout<<"\n";}return;}
 int lo=(n[j]+1)/2,hi=min(n[j],j?P:H);if(j>1&&n[j]==n[j-1])lo=max(lo,s[j-1]);for(int x=lo;x<=hi&&x<=rem;x++){s[j]=x;d[j]=n[j]-x;rec(j+1,rem-x);}}
int main(int argc,char**argv){int slo=argc>1?atoi(argv[1]):29,shi=argc>2?atoi(argv[2]):30;init();set<A> h;string row;while(getline(cin,row)){if(row.find(',')==string::npos)continue;for(char&x:row)if(x==',')x=' ';istringstream ss(row);A a;for(auto&x:a)if(!(ss>>x)||x<0||x>2*P)return 3;sort(a.begin()+1,a.end());h.insert(a);}for(auto a:h){n=a;long long t=tested,f=failed;for(int S=slo;S<=shi;S++)rec(0,S);cerr<<"tested "<<tested-t<<" fail "<<failed-f<<" total "<<tested<<" / "<<failed<<"\n";}cerr<<"FINAL "<<tested<<" / "<<failed<<"\n";}
