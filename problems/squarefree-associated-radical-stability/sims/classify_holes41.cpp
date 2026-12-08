// Exact hereditary-family and minimal-hole classification, n <= 6.
// g++ -O3 -std=c++17 classify_holes41.cpp -o classify; ./classify > seeds.txt
#include <bits/stdc++.h>
#include <boost/rational.hpp>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint64_t;using Z=boost::multiprecision::cpp_int;using Q=boost::rational<Z>;
using B=array<int,6>;
vector<U> nextD(const vector<U>&a,int n){vector<U>b;int sh=1<<(n-1);for(U x:a)for(U y:a)if((x&y)==y)b.push_back(x|(y<<sh));return b;}
vector<array<unsigned char,64>> perms(int n){vector<array<unsigned char,64>>r;vector<int>p(n);iota(p.begin(),p.end(),0);do{array<unsigned char,64>a{};for(int m=0;m<1<<n;m++){int t=0;for(int i=0;i<n;i++)if(m>>i&1)t|=1<<p[i];a[m]=t;}r.push_back(a);}while(next_permutation(p.begin(),p.end()));return r;}
U perm(U x,const array<unsigned char,64>&p){U y=0;while(x){int i=__builtin_ctzll(x);x&=x-1;y|=U(1)<<p[i];}return y;}
vector<int> gens(U x,int n){vector<int>g;for(int m=1;m<(1<<n);m++)if(x>>m&1){bool max=true;for(int j=0;j<n;j++)if(!(m>>j&1)&&(x>>(m|1<<j)&1)){max=false;break;}if(max)g.push_back(m);}return g;}
// Dual LP: maximize b*w subject to w>=0 and sum_{i in G} w_i<=1.
// Slack basis initially feasible; exact Bland pivot rule, no floating point.
Q dual(const vector<int>&g,const B&b,int n){int m=g.size();vector<vector<Q>>d(m+1,vector<Q>(n+1));vector<int>basic(m),nonbasic(n);for(int i=0;i<m;i++){basic[i]=n+i;for(int j=0;j<n;j++)d[i][j]=(g[i]>>j)&1;d[i][n]=1;}for(int j=0;j<n;j++){nonbasic[j]=j;d[m][j]=-b[j];}
 while(true){int s=-1;for(int j=0;j<n;j++)if(d[m][j]<Q(0)&&(s==-1||nonbasic[j]<nonbasic[s]))s=j;if(s==-1)return d[m][n];int r=-1;for(int i=0;i<m;i++)if(d[i][s]>Q(0)&&(r==-1||d[i][n]/d[i][s]<d[r][n]/d[r][s]||(d[i][n]/d[i][s]==d[r][n]/d[r][s]&&basic[i]<basic[r])))r=i;assert(r!=-1);Q inv=Q(1)/d[r][s];for(int i=0;i<=m;i++)if(i!=r)for(int j=0;j<=n;j++)if(j!=s)d[i][j]-=d[r][j]*d[i][s]*inv;for(int j=0;j<=n;j++)if(j!=s)d[r][j]*=inv;for(int i=0;i<=m;i++)if(i!=r)d[i][s]*=-inv;d[r][s]=inv;swap(basic[r],nonbasic[s]);}
}
vector<B> holes(const vector<int>&g,int n,int s,long long&lp){int q=s+1,pw[7];pw[0]=1;for(int i=1;i<=n;i++)pw[i]=pw[i-1]*q;vector<unsigned char>dp(pw[n]),bad(pw[n]);B b{};function<void(int,int)> rec=[&](int i,int r){if(i+1==(int)g.size()){int h=0;for(int v=0;v<n;v++)h+=pw[v]*(b[v]+r*((g[i]>>v)&1));dp[h]=1;return;}for(int k=0;k<=r;k++){rec(i+1,r-k);for(int v=0;v<n;v++)b[v]+=(g[i]>>v)&1;}for(int v=0;v<n;v++)b[v]-=(r+1)*((g[i]>>v)&1);};rec(0,s);for(int i=0;i<n;i++)for(int base=0;base<pw[n];base+=pw[i+1])for(int j=s-1;j>=0;j--)for(int r=0;r<pw[i];r++)dp[base+j*pw[i]+r]|=dp[base+(j+1)*pw[i]+r];vector<B>out;
 for(int h=0;h<pw[n];h++){int z=h;bool interior=true;for(int i=0;i<n;i++){b[i]=z%q;z/=q;if(b[i]==0||b[i]==s)interior=false;}if(!interior||dp[h])continue;bool infeas=false;for(int i=0;i<n;i++)if(b[i]>1&&bad[h-pw[i]])infeas=true;if(!infeas){lp++;infeas=dual(g,b,n)>Q(s);}if(infeas)bad[h]=1;else out.push_back(b);}
 return out;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):6;vector<U>D{0,1};for(int n=1;n<=maxn;n++){D=nextD(D,n);auto ps=perms(n);unordered_set<U>seen;seen.reserve(D.size()*1.1);long long types=0,full=0,non=0,lp=0,all[5]={},base[5]={},orb[5]={};for(U x:D){if(seen.count(x))continue;vector<int>aut;for(int i=0;i<(int)ps.size();i++){U y=perm(x,ps[i]);seen.insert(y);if(x==y)aut.push_back(i);}types++;bool good=true;for(int j=0;j<n;j++)if(!(x>>(1<<j)&1))good=false;if(!good)continue;full++;auto g=gens(x,n);vector<B>prev;bool any=false;for(int s=2;s<=n-2;s++){auto h=holes(g,n,s,lp);all[s]+=h.size();any|=!h.empty();set<B>done;for(auto v:h){bool red=false;for(int m:g){auto r=v;for(int i=0;i<n;i++)r[i]-=(m>>i)&1;if(find(prev.begin(),prev.end(),r)!=prev.end()){red=true;break;}}if(red)continue;base[s]++;if(done.count(v))continue;orb[s]++;for(int p:aut){B r{};for(int i=0;i<n;i++)r[__builtin_ctz(ps[p][1<<i])]=v[i];done.insert(r);}cout<<n<<" "<<hex<<x<<dec<<" "<<s<<" ";for(int i=0;i<n;i++)cout<<v[i];cout<<"\n";}prev=move(h);}if(any)non++;}
 cerr<<"n="<<n<<" labeled="<<D.size()<<" seen="<<seen.size()<<" types="<<types<<" full="<<full<<" nonnormal="<<non<<" lp="<<lp<<" holes="<<all[2]<<","<<all[3]<<","<<all[4]<<" seeds="<<base[2]<<","<<base[3]<<","<<base[4]<<" seed_orbits="<<orb[2]<<","<<orb[3]<<","<<orb[4]<<"\n";assert(seen.size()==D.size());}
}
