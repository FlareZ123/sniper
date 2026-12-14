#include <algorithm>
#include <iostream>
#include <vector>
#include <string>
#include <map>
using namespace std; using U=__uint128_t;
U choose(int n,int k){if(k<0||k>n)return 0; U a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
string dec(U a){string s;do{s+=char('0'+a%10);a/=10;}while(a);reverse(s.begin(),s.end());return s;}
struct P{vector<int> a,pre,con;int len;U weight;};
void gen(int n,int rem,int maxpart,vector<int>&a,vector<P>&v){if(!rem){P p;p.a=a;p.len=a.size();p.pre.assign(n+1,n);p.pre[0]=0;for(int j=0;j<p.len;j++)p.pre[j+1]=p.pre[j]+a[j];p.con.assign(n+1,0);for(int j=1;j<=n;j++)for(int x:a)p.con[j]+=min(j,x);p.weight=1;int left=p.len;for(int j=0;j<p.len;){int k=j;while(k<p.len&&a[k]==a[j])k++;p.weight*=choose(left,k-j);left-=k-j;j=k;}v.push_back(p);return;}for(int k=min(rem,maxpart);k>=1;k--){a.push_back(k);gen(n,rem-k,k,a,v);a.pop_back();}}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):30;if(N<1||N>60)return 2;cout<<"n f(n)\n";for(int n=1;n<=N;n++){vector<P>v;vector<int>a;gen(n,n,n,a,v);U s=0;for(auto&A:v)for(auto&B:v){if(A.len+B.len>n+1||A.a[0]>B.len||B.a[0]>A.len)continue;bool ok=1;for(int r=2;r<A.len;r++)if(A.pre[r]>B.con[r]){ok=0;break;}if(ok)s+=A.weight*B.weight;}U f=2*s-choose(2*n-2,n-1);cout<<n<<" "<<dec(f)<<"\n";}}
