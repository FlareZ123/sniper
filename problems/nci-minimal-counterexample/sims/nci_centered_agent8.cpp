// Exact centered moments for two fixed centers 1/3,2/3.
#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
U choose(int n,int k){if(k<0||k>n)return 0;U a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
U ipow(int a,int k){U x=1;while(k--)x*=a;return x;}
U gcdU(U a,U b){while(b){U c=a%b;a=b;b=c;}return a;} string st(U a){if(!a)return"0";string s;while(a){s+=char('0'+a%10);a/=10;}reverse(s.begin(),s.end());return s;}
struct Fr{U a=0,b=1;}; Fr reduce(U a,U b){U g=gcdU(a,b);return{a/g,b/g};} bool lessF(Fr a,Fr b){bool rev=false;for(;;){U qa=a.a/a.b,qb=b.a/b.b;if(qa!=qb)return rev?qa>qb:qa<qb;a.a%=a.b;b.a%=b.b;if(!a.a||!b.a){if(!a.a&&!b.a)return false;return rev?!b.a:!a.a;}swap(a.a,a.b);swap(b.a,b.b);rev=!rev;}} Fr mul(Fr a,Fr b){U g=gcdU(a.a,b.b),h=gcdU(b.a,a.b);return reduce((a.a/g)*(b.a/h),(a.b/h)*(b.b/g));}
// Groups are exchangeable classes of private variables, with multiplicity cnt.
U countLE(const vector<int>& pred,const vector<int>& cnt,int lo,int hi){int k=cnt.size(),n=0;vector<int> mult(k);int full=0,rad=1;for(int j=0;j<k;j++){mult[j]=rad;full+=cnt[j]*rad;rad*=cnt[j]+1;n+=cnt[j];}int nr=n-(lo>=0)-(hi>=0);vector<int> cur(k,0);unordered_map<uint64_t,U> memo;memo.reserve(512);
 function<U(int,int,int,int)> rec=[&](int state,int done,int placed,int k0)->U{if(state==full)return 1;uint64_t key=((uint64_t)state<<5)|(k0+1);auto it=memo.find(key);if(it!=memo.end())return it->second;U res=0;for(int i=0;i<k;i++){if(cur[i]==cnt[i]||(done&pred[i])!=pred[i])continue;U w=cnt[i]-cur[i];int next=k0;int freeplaced=placed-(lo>=0&&cur[lo])-(hi>=0&&cur[hi]);if(i==lo){if(hi>=0){w*=choose(nr,freeplaced);next=freeplaced;}else w*=choose(nr,freeplaced)*ipow(2,nr-freeplaced);}if(i==hi){if(lo>=0){assert(k0>=0);int k1=freeplaced-k0;w*=choose(nr-k0,k1);next=-1;}else w*=choose(nr,freeplaced)*ipow(2,freeplaced);}cur[i]++;res+=w*rec(state+mult[i],done|(cur[i]==cnt[i]?1<<i:0),placed+1,next);cur[i]--;}
 return memo[key]=res;};return rec(0,0,0,-1);}
Fr singles[9]={{2,15},{121,810},{41,405},{121,810},{11,81},{47,324},{41,405},{47,324},{2,81}};
using I=__int128_t;
U D=ipow(3,18)*6402373705728000ULL;
I scaled(Fr f){assert(D%f.b==0);return I(f.a*(D/f.b));}
string si(I a){return a<0?"-"+st(U(-a)):st(U(a));}
map<array<int,4>,Fr> exactpair;
map<string,I> mindel,maxdel,maxtau,maxtausp;
struct Out{map<string,Fr> ma,mi,sp,nn;};
Out calculate(int N){Out o;int pmax=N==2?1:4;int nf=1;for(int i=0;i<N;i++)nf*=9;for(int pat=0;pat<=pmax;pat++){
 vector<vector<int>> inc(N);int n0=0;if(pat>=1&&pat<=3){vector<pair<int,int>> pairs={{0,1},{1,2},{0,2}};for(int j=0;j<pat;j++){auto[a,b]=pairs[j];inc[a].push_back(n0);inc[b].push_back(n0++);}}if(pat==4){for(auto&a:inc)a.push_back(n0);n0++;}vector<int>d;int bits=0;for(auto&a:inc){d.push_back(a.size());bits+=a.size();}
 for(int f=0;f<nf;f++){int ff=f;vector<int> fixed;bool haslo=false,hashi=false;string key;for(int i=0;i<N;i++){int v=ff%9;ff/=9;fixed.push_back(v);haslo|=v%3;hashi|=v/3;key+=char('0'+v);}sort(key.begin(),key.end());string rk;for(int z:fixed)rk+=char('0'+(z%3)*3+z/3);sort(rk.begin(),rk.end());key=min(key,rk);
 int frev=0;for(int i=N-1;i>=0;i--)frev=frev*9+(fixed[i]%3)*3+fixed[i]/3;if(N==3&&f>frev)continue;
 int lo=haslo?n0:-1,hi=hashi?n0+haslo:-1;int nbase=n0+haslo+hashi;
 for(int roles=0;roles<(1<<bits);roles++){int off=0;bool valid=true;vector<vector<int>> neg(N),pos(N);vector<vector<int>> role(N,vector<int>(n0,-1));vector<int> cnt(nbase,1);
 for(int i=0;i<N;i++){for(int j=0;j<d[i];j++){int z=(roles>>(off++)&1);role[i][inc[i][j]]=z;(z?neg[i]:pos[i]).push_back(inc[i][j]);}int a=fixed[i]%3,b=fixed[i]/3;if(a)(a==2?neg[i]:pos[i]).push_back(lo);if(b)(b==2?neg[i]:pos[i]).push_back(hi);if(neg[i].size()>2||pos[i].size()>4){valid=false;break;}int n=2-neg[i].size(),p=4-pos[i].size();if(n){neg[i].push_back(cnt.size());cnt.push_back(n);}if(p){pos[i].push_back(cnt.size());cnt.push_back(p);}}
 if(!valid)continue;int nr=accumulate(cnt.begin(),cnt.end(),0)-haslo-hashi;U denom=1;for(int j=2;j<=nr;j++)denom*=j;if(haslo||hashi)denom*=ipow(3,nr);
 U c=0;for(int orient=0;orient<(1<<N);orient++){vector<int> pred(cnt.size(),0);if(haslo&&hashi)pred[hi]|=1<<lo;for(int i=0;i<N;i++){auto&a=(orient>>i&1)?pos[i]:neg[i];auto&b=(orient>>i&1)?neg[i]:pos[i];int mask=0;for(int x:a)mask|=1<<x;for(int y:b)pred[y]|=mask;}c+=countLE(pred,cnt,lo,hi);}assert(c<=denom);Fr r=reduce(c,denom);bool special=N==3&&pat==3&&roles==63;auto&M=special?o.sp:o.ma;if(!M.count(key)||lessF(M[key],r))M[key]=r;if(!o.mi.count(key)||lessF(r,o.mi[key]))o.mi[key]=r;if(N==2&&pat==1&&roles==3){if(!o.nn.count(key)||lessF(r,o.nn[key]))o.nn[key]=r;}
 if(N==2){
 if(pat==1)exactpair[{fixed[0],fixed[1],role[0][0],role[1][0]}]=r;
 I dl=scaled(r)-scaled(mul(singles[fixed[0]],singles[fixed[1]]));
 if(!mindel.count(key)||dl<mindel[key])mindel[key]=dl;
 if(!maxdel.count(key)||dl>maxdel[key])maxdel[key]=dl;
 }else{
 I tau=scaled(r)+2*scaled(mul(mul(singles[fixed[0]],singles[fixed[1]]),singles[fixed[2]]));
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){
  Fr pr=mul(singles[fixed[i]],singles[fixed[j]]);
  for(int z=0;z<n0;z++)if(role[i][z]>=0&&role[j][z]>=0)pr=exactpair.at({fixed[i],fixed[j],role[i][z],role[j][z]});
  tau-=scaled(mul(pr,singles[fixed[3-i-j]]));
 }
 auto &mt=special?maxtausp:maxtau;
 if(!mt.count(key)||tau>mt[key])mt[key]=tau;
 }
 if(pat==0){Fr expect{1,1};for(int i=0;i<N;i++)expect=mul(expect,singles[fixed[i]]);assert(expect.a==r.a&&expect.b==r.b);}
 }
 }
 cerr<<"done "<<N<<" pattern "<<pat<<endl;
 }return o;}
int main(){auto p=calculate(2);calculate(3);cout<<"D "<<st(D)<<endl;for(auto[k,v]:mindel)cout<<"P "<<k<<" "<<si(v)<<" "<<si(maxdel[k])<<endl;for(auto[k,v]:p.nn)cout<<"N "<<k<<" "<<si(scaled(v)-scaled(mul(singles[k[0]-'0'],singles[k[1]-'0'])))<<endl;for(auto[k,v]:maxtau)cout<<"T "<<k<<" "<<si(v)<<" "<<(maxtausp.count(k)?si(maxtausp[k]):"-")<<endl;}
