// Exact finite checks for the unweighted F13 mass117 empty-plane obstruction.
// g++ -O3 -std=c++17 Thin117Agent95.cpp -o thin117 && ./thin117
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using V=vector<int>;using VV=vector<V>;
constexpr int p=13;int pw[p][13],iv[p];
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int a){assert(a>0&&a<p);return iv[a];}
int ev(const V& c,int x){int y=0;for(auto i=c.rbegin();i!=c.rend();i++)y=mod(y*x+*i);return y;}
void setup(){for(int x=0;x<p;x++){pw[x][0]=1;for(int j=1;j<=12;j++)pw[x][j]=mod(pw[x][j-1]*x);iv[x]=pw[x][11];}}
struct Profile{V c;int pairs;}; vector<Profile> center[p];
set<V> classic;V f(p);long long raw=0;int constants=0,degree6=0,degree7=0,degree8center=0;
void profile(){raw++;int m[12]={};for(int j=1;j<=3;j++){for(int x=0;x<p;x++)m[j]+=f[x]*pw[x][j];if(mod(m[j]))return;}
 for(int j=4;j<=6;j++){for(int x=0;x<p;x++)m[j]+=f[x]*pw[x][j];m[j]=mod(-m[j]);}
 int pairs=0;for(int x:f)pairs+=x*(x-1)/2;
 if(!m[4]){if(m[5]){assert(pairs>=14);degree7++;}else if(m[6]){assert(classic.count(f));degree6++;}else{assert(f==V(p,1));constants++;}return;}
 if(m[5])return;
 V c;for(int d=6;d>=1;d--){int z=0;for(int x=0;x<p;x++)z+=f[x]*pw[x][12-d];c.push_back(mod(-z));}center[m[4]].push_back({c,pairs});degree8center++;
}
void rec(int i,int rem){if(i==p){if(!rem)profile();return;}for(int x=0;x<=min(9,rem);x++){f[i]=x;rec(i+1,rem-x);}}
void profileCensus(){for(int a=0;a<p;a++)for(int sgn:{1,-1})for(int b:{1,7}){V f;for(int x=0;x<p;x++)f.push_back(mod(b*(1+sgn*pw[mod(x-a)][6])));classic.insert(f);}
 assert(classic.size()==52);rec(0,13);assert(constants==1&&degree6==52&&degree7==156&&degree8center==162);
 cout<<"mass13 capped profiles "<<raw<<" constant "<<constants<<" degree6 "<<degree6<<" degree7 "<<degree7<<" centered degree8 "<<degree8center<<"\n";
 for(int a=1;a<p;a++)for(int b=0;b<p;b++){int m=0;for(int x=0;x<p;x++)m+=mod(a*x*x+b);assert(m>=52);}
 for(int c=1;c<p;c++)for(int l=0;l<p;l++)for(int d=0;d<p;d++){V v;for(int x=0;x<p;x++)v.push_back(mod(d+l*x+c*pw[x][6]));if(*max_element(v.begin(),v.end())>9)continue;int m=accumulate(v.begin(),v.end(),0),a=min(c,p-c);if(m==26)assert(l==0&&((a<=2&&d==2)||((a==5||a==6)&&d==8)));if(m==39&&(c==6||c==7))assert(l==0&&d==9);}
 cout<<"small polynomial ranges PASS\n";
}
VV reps4={{0,1,2,3},{0,1,2,4},{0,1,2,5},{0,1,2,6},{0,1,3,4},{0,1,3,9},{0,1,3,11}};
VV reps5={{0,1,2,3,4},{0,1,2,3,5},{0,1,2,3,6},{0,1,2,3,7},{0,1,2,3,8},{0,1,2,4,5},{0,1,2,4,7},{0,1,2,4,10},{0,1,2,5,6},{0,1,2,6,9}};
void coverage(const VV& reps,int n){set<int> masks;for(auto r:reps)for(int a=1;a<p;a++)for(int b=0;b<p;b++){int m=0;for(int x:r)m|=1<<mod(a*x+b);masks.insert(m);}int cnt=0;for(int m=0;m<(1<<p);m++)if(__builtin_popcount((unsigned)m)==n){assert(masks.count(m));cnt++;}assert(cnt==(int)masks.size());cout<<"affine missing-"<<n<<" coverage "<<cnt<<"\n";}
V occupied(const V& r){V z;for(int x=0;x<p;x++)if(find(r.begin(),r.end(),x)==r.end())z.push_back(x);return z;}
V weights(const V& z){V w;for(int x:z){int d=1;for(int y:z)if(x!=y)d=mod(d*(x-y));w.push_back(inv(d));}return w;}
bool allowed(int x){return x==0||x==1||x==12||x==6||x==7;}
bool B(int x){return x==6||x==7;}
void rank2(){int cases=0;for(auto r:reps5){V z=occupied(r),w=weights(z);for(int h=0;h<8;h++){VV pats;for(int a=0;a<p;a++)for(int b=0;b<p;b++)if(a||b){V v;bool ok=true;for(int i=0;i<8;i++)if(i!=h){int x=mod(w[i]*(a+b*z[i]));v.push_back(x);ok&=allowed(x);}if(ok)pats.push_back(v);}bool zero=false,fixedB=false;for(int i=0;i<7;i++){zero|=all_of(pats.begin(),pats.end(),[&](const V&v){return !v[i];});fixedB|=all_of(pats.begin(),pats.end(),[&](const V&v){return B(v[i]);});}assert(zero||(pats.size()<=2&&fixedB));cases++;}}
 cout<<"rank2 heavy-position cases "<<cases<<" PASS\n";
}
VV nullRows={{-9,2,2,0,2,0,0,0,0},{-9,2,0,2,0,0,0,0,0},{30,-275,42,58,0,70,0,0,0},{1,-1,1,0,0,0,0,0,0},{-9,2,0,2,0,0,0,0,0},{-9,2,0,0,2,0,0,2,0},{-6,-6,-14,-14,55,0,0,0,0}};
void rank3(){for(int j=0;j<(int)reps4.size();j++){V z=occupied(reps4[j]),w=weights(z),r=nullRows[j];assert(accumulate(r.begin(),r.end(),0)!=0);int count=0;for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++){V v;for(int i=0;i<9;i++)v.push_back(mod(w[i]*(a+b*z[i]+c*z[i]*z[i])));if(!all_of(v.begin(),v.end(),allowed))continue;int dot=0;for(int i=0;i<9;i++)dot+=r[i]*(v[i]==0?0:B(v[i])?7:2);assert(dot==0);count++;}cout<<"rank3 orbit "<<j<<" valid numerators "<<count<<" PASS\n";}}
VV subsets={{1,2,4},{6},{1},{0},{2},{1,4,7},{4}};
using Lists=vector<vector<Profile>>;
long long stages[6]={},total=0;
V interp(const V& z,int n,const V& y){V v=y;for(int t=n;t<(int)z.size();t++){int r=0;for(int i=0;i<n;i++){int q=1;for(int j=0;j<n;j++)if(i!=j)q=mod(q*mod(z[t]-z[j])*inv(mod(z[i]-z[j])));r+=y[i]*q;}v.push_back(mod(r));}return v;}
void coupled(const V& z,const V& w,const V& subset,const Lists& L,int depth){if(depth==6){int b=0;for(int i:subset){int a=1000;for(auto x:L[i])a=min(a,x.pairs);b+=a;}assert(10*b>78*(int)subset.size());total++;return;}
 int n=depth+3;VV vals;for(int i=0;i<9;i++){V v;for(auto x:L[i])v.push_back(mod(x.c[depth]*inv(w[i])));sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());vals.push_back(v);}V y;
 function<void(int)> search=[&](int i){if(i==n){V v=interp(z,n,y);for(int k=n;k<9;k++)if(find(vals[k].begin(),vals[k].end(),v[k])==vals[k].end())return;Lists LL;for(int k=0;k<9;k++){vector<Profile> a;for(auto x:L[k])if(x.c[depth]==mod(w[k]*v[k]))a.push_back(x);assert(!a.empty());LL.push_back(a);}stages[depth]++;coupled(z,w,subset,LL,depth+1);return;}for(int x:vals[i]){y.push_back(x);search(i+1);y.pop_back();}};search(0);
}
void degree8(){set<int> scaleClasses;for(int c:{1,2,4,7})for(int s=1;s<p;s++)scaleClasses.insert(mod(c*pw[s][8]));assert(scaleClasses.size()==12);for(int j=0;j<(int)reps4.size();j++){V z=occupied(reps4[j]),w=weights(z);long long before=total;for(int c:{1,2,4,7}){Lists L;for(int x:w)L.push_back(center[mod(c*x)]);assert(all_of(L.begin(),L.end(),[](auto&x){return !x.empty();}));coupled(z,w,subsets[j],L,0);}cout<<"degree8 orbit "<<j<<" coupled leaves "<<total-before<<" PASS\n";}cout<<"degree8 stages";for(int x:stages)cout<<" "<<x;cout<<" leaves "<<total<<"\n";}
int main(){setup();profileCensus();coverage(reps4,4);coverage(reps5,5);rank2();rank3();degree8();cout<<"THIN117 EXACT CERTIFICATE PASS\n";}
