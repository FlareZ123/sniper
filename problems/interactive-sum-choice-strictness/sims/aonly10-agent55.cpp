// Exact restricted A-only minimax. Adapted from Agent28 nine-row proof;
// new multi-freeze terminal certificates are optional and only certify wins.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
constexpr int P=10,ALL=(1<<P)-1,MAXQ=20;
using State=vector<uint16_t>;int q;
long long calls,hits,fin,ufin,ff,ff2;
struct Bound{int lose=-1,win=10000;};unordered_map<string,Bound>memo;
int pc(unsigned x){return __builtin_popcount(x);}
int rtab[P+1][P+1][MAXQ+2][MAXQ+1];
int bnd(int p,int k,int t,int w){return rtab[p][k][t][w];}
void precompute(){for(int p=1;p<=P;p++)for(int k=0;k+p<=P;k++)for(int t=1;t<=MAXQ+1;t++)for(int w=0;w<=MAXQ;w++){int best=0;__int128 num=1,den=1;for(int s=1;s<=p;s++){if(t>1){num*=s*(t-1);den*=s*(t-1)+1;}else{num=0;den=1;}best=max(best,int((__int128)w*(k+p-s+1)*(den-num)/den));}if(!k){int a[]={0,3,6,9,12,16,20,24,28};if(p<=8)best=min(best,a[p]*w/(3*t));}rtab[p][k][t][w]=best;}}
int repair(const State&s,int limit){int bcolors=0;unsigned free=0;array<int,P>sizes{};for(int x:s){if(x>>P)bcolors++;else free|=x&ALL;for(int i=0;i<P;i++)if(x>>i&1)sizes[i]++;}int best=limit+1,cost=0;for(int i=0;i<P;i++)if(!(free>>i&1))cost+=bcolors-sizes[i]+1;if(cost<=limit)return cost;array<vector<int>,P>lst;for(int x:s)for(int i=0;i<P;i++)if(x>>i&1)lst[i].push_back(x);auto go=[&](auto&&self,int covered,int ct,int weight)->void{if(ct*weight>=best)return;if(covered==ALL){best=ct*weight;return;}int v=-1,sz=100;for(int i=0;i<P;i++)if(!(covered>>i&1)&&(int)lst[i].size()<sz){v=i;sz=lst[i].size();}int last=-1;for(int x:lst[v]){if(x==last)continue;last=x;self(self,covered|(x&ALL),ct+1,weight+(x>>P));if(!best)return;}};go(go,0,0,0);return best;}
// Exact row-permutation canonicalization (full serialized state, not hashes).
string key(const State&s){array<vector<int>,P>sig;array<array<int,P>,P>pair{};for(int x:s)for(int i=0;i<P;i++)if(x>>i&1){sig[i].push_back((x>>P)*16+pc(x&ALL));for(int j=0;j<P;j++)if(x>>j&1)pair[i][j]++;}for(auto&v:sig)sort(v.begin(),v.end());array<int,P>order;for(int i=0;i<P;i++)order[i]=i;sort(order.begin(),order.end(),[&](int a,int b){return sig[a]<sig[b]||(sig[a]==sig[b]&&a<b);});array<int,P>rank{};for(int i=1;i<P;i++)rank[order[i]]=rank[order[i-1]]+(sig[order[i]]!=sig[order[i-1]]);array<array<int,P>,P>ps{};for(int i=0;i<P;i++){for(int j=0;j<P;j++)ps[i][j]=rank[j]*128+pair[i][j];sort(ps[i].begin(),ps[i].end());}sort(order.begin(),order.end(),[&](int a,int b){if(rank[a]!=rank[b])return rank[a]<rank[b];if(ps[a]!=ps[b])return ps[a]<ps[b];return a<b;});State best;bool first=true;array<uint64_t,P>inc{};bool small=s.size()<=64;if(small)for(int h=0;h<(int)s.size();h++)for(int j=0;j<P;j++)if(s[h]>>j&1)inc[j]|=1ull<<h;auto less=[&](int a,int b){return small?inc[a]<inc[b]:a<b;};auto rec=[&](auto&&self,int i)->void{if(i==P){array<int,P>perm;for(int j=0;j<P;j++)perm[order[j]]=j;State t;for(int x:s){int z=x&~ALL;for(int j=0;j<P;j++)if(x>>j&1)z|=1<<perm[j];t.push_back(z);}sort(t.begin(),t.end());if(first||t<best){best=move(t);first=false;}return;}int j=i+1;while(j<P&&rank[order[i]]==rank[order[j]]&&ps[order[i]]==ps[order[j]])j++;sort(order.begin()+i,order.begin()+j,less);do{self(self,j);}while(next_permutation(order.begin()+i,order.begin()+j,less));};rec(rec,0);string k;for(int x:best){k.push_back(char(x&255));k.push_back(char(x>>8));}return k;}
static const int multi[22][21]={
{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0},
{0,10,20,30,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200},
{0,4,8,12,16,20,24,28,32,36,41,45,49,53,57,61,65,69,73,77,82},
{0,2,5,8,11,14,17,20,22,25,28,31,34,37,40,43,45,48,51,54,57},
{0,2,4,6,8,10,12,15,17,19,21,23,25,27,30,32,34,36,38,40,43},
{0,1,3,5,7,8,10,12,14,16,17,19,21,23,24,26,28,30,32,33,35},
{0,1,3,4,6,7,9,10,12,14,15,17,18,20,21,23,24,26,28,29,31},
{0,1,2,4,5,7,8,9,11,12,14,15,17,18,19,21,22,24,25,27,28},
{0,1,2,3,5,6,7,9,10,11,13,14,15,17,18,19,21,22,23,25,26},
{0,1,2,3,5,6,7,8,10,11,12,13,15,16,17,18,20,21,22,24,25},
{0,1,2,3,4,6,7,8,9,10,12,13,14,15,17,18,19,20,21,23,24},
{0,1,2,3,4,5,7,8,9,10,11,13,14,15,16,17,18,20,21,22,23},
{0,1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,21,23},
{0,1,2,3,4,5,6,7,9,10,11,12,13,14,15,16,18,19,20,21,22},
{0,1,2,3,4,5,6,7,8,10,11,12,13,14,15,16,17,18,20,21,22},
{0,1,2,3,4,5,6,7,8,9,11,12,13,14,15,16,17,18,19,20,22},
{0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,19,20,21},
{0,1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21},
{0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21},
{0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21},
{0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,19,20,21},
{0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,21}
};
struct Strategy{int h,t,repair,bound;};vector<Strategy>strategies;
void set_strategies(const vector<int>&w){strategies.clear();int s=0,m=w.size();for(int h=0;h<=m;h++){for(int t=1;t<=m-h+1;t++){int r=h+t-1,tail=0;for(int j=r;j<min(m,r+P);j++)tail+=w[j];int b=t>m-h?0:min(bnd(P,0,t,q-s),P*tail);b=min(b,multi[t][q-s]);strategies.push_back({h,t,b,P*(h+t)+b});}if(h<m)s+=w[h];}sort(strategies.begin(),strategies.end(),[](auto a,auto b){return a.bound<b.bound;});}
bool uniform(const State&s,int rem){array<int,P>sizes{};vector<int>b;for(int x:s){if(x>>P)b.push_back(x);for(int j=0;j<P;j++)sizes[j]+=x>>j&1;}reverse(b.begin(),b.end());for(int z=0;z<min(16,(int)strategies.size());z++){auto[h,t,rep,raw]=strategies[z];if(rep>rem)continue;array<int,P>forbidden{};for(int i=0;i<h;i++)for(int j=0;j<P;j++)forbidden[j]+=b[i]>>j&1;int c=rep;for(int j=0;j<P;j++)if(sizes[j]-forbidden[j]<t)c+=h+t-sizes[j];if(c<=rem)return true;}return false;}
// Freeze one or two known colors. For k frozen colors covering P-p rows,
// charge (p+k)*fixedWeight, and use shifted priority or tail-window bound.
bool freeze(const State&s,int rem,int kmax){array<int,P>sizes{};vector<int>b;for(int x:s){if(x>>P)b.push_back(x);for(int j=0;j<P;j++)sizes[j]+=x>>j&1;}reverse(b.begin(),b.end());auto test=[&](int i,int j)->bool{int x=s[i],y=j<0?0:s[j];int mask=(x|y)&ALL,k=j<0?1:2,w=(x>>P)+(y>>P),p=P-pc(mask);if(!mask||!p||p+k>P)return false;int fixed=(p+k)*w;if(fixed>rem)return false;vector<int>v=b;for(int z:{x,y})if(z>>P){auto it=find(v.begin(),v.end(),z);assert(it!=v.end());v.erase(it);}int m=v.size(),W=q-w;array<int,P>forb{};for(int h=0;h<=m;h++){for(int t=1;t<=m-h+1;t++){int c=0;for(int z=0;z<P;z++)if(!(mask>>z&1)&&sizes[z]-forb[z]<t)c+=h+t-sizes[z];if(c+fixed>rem)continue;int tail=0;for(int z=h+t-1;z<min(m,h+t-1+p);z++)tail+=v[z]>>P;int R=min(bnd(p,k,t,W),(p+k)*tail);if(c+fixed+R<=rem)return true;}if(h<m){W-=v[h]>>P;for(int z=0;z<P;z++)forb[z]+=v[h]>>z&1;}}return false;};if(kmax==1){for(int i=0;i<(int)s.size();i++){int x=s[i];if(i&&x==s[i-1])continue;if(!(x&ALL)||pc(x&ALL)<2&&(x>>P)>0)continue;if(test(i,-1))return true;}return false;}for(int i=0;i<(int)s.size();i++){int x=s[i];if(i&&x==s[i-1]||!(x&ALL))continue;for(int j=i+1;j<(int)s.size();j++){int y=s[j];if(j>i+1&&y==s[j-1]||!(y&ALL))continue;int m=(x|y)&ALL;if(pc(m)<4||m==(x&ALL)||m==(y&ALL))continue;if(test(i,j))return true;}}return false;}
bool freezeFree(const State&s,int rem){int mask=0,k=0;for(;;){int best=0,bn=0;for(int x:s)if(!(x>>P)){int n=pc((x&ALL)&~mask);if(n>bn){bn=n;best=x&ALL;}}if(!bn)break;mask|=best;++k;}int p=P-pc(mask);if(k<2||p==0)return false;array<int,P>sizes{};vector<int>b;for(int x:s){if(x>>P)b.push_back(x);for(int j=0;j<P;j++)sizes[j]+=x>>j&1;}reverse(b.begin(),b.end());int m=b.size(),W=q;array<int,P>forb{};for(int h=0;h<=m;h++){for(int t=1;t<=m-h+1;t++){int c=0;for(int z=0;z<P;z++)if(!(mask>>z&1)&&sizes[z]-forb[z]<t)c+=h+t-sizes[z];if(c>rem)continue;int tail=0;for(int z=h+t-1;z<min(m,h+t-1+p);z++)tail+=b[z]>>P;int R=min(bnd(p,k,t,W),(p+k)*tail);if(c+R<=rem)return true;}if(h<m){W-=b[h]>>P;for(int z=0;z<P;z++)forb[z]+=b[h]>>z&1;}}return false;}
// Two-cover terminal. Candidate enumeration can be truncated: any
// successful pair itself is a deterministic winning certificate.
bool twoCover(const State&s,int rem){
 struct C{vector<int> v;int n,w;};vector<C>cs;array<vector<int>,P>lst;
 for(int i=0;i<(int)s.size();i++)for(int j=0;j<P;j++)if(s[i]>>j&1)lst[j].push_back(i);
 // Generate deterministic diverse greedy covers. Force one color when useful;
 // vary trade-off between weight and the number of as-yet uncovered rows.
 auto add=[&](int first,int mode){int mask=0;vector<int>v;if(first>=0){v.push_back(first);mask=s[first]&ALL;}
 while(mask!=ALL){int pick=-1,bnum=0,bden=1;for(int i=0;i<(int)s.size();i++){int n=pc((s[i]&ALL)&~mask),w=s[i]>>P;if(!n)continue;int num=mode==0?w+1:mode==1?2*w+1:mode==2?w+2:w+1,den=mode==3?n*n:n;if(pick<0||num*bden<bnum*den||(num*bden==bnum*den&&i<pick)){pick=i;bnum=num;bden=den;}}if(pick<0)return;v.push_back(pick);mask|=s[pick]&ALL;}
 for(int i=(int)v.size()-1;i>=0;i--){int m=0;for(int j=0;j<(int)v.size();j++)if(i!=j)m|=s[v[j]]&ALL;if(m==ALL)v.erase(v.begin()+i);}
 sort(v.begin(),v.end());for(auto&c:cs)if(c.v==v)return;int w=0;for(int i:v)w+=s[i]>>P;if((int)v.size()*w>2*rem)return;cs.push_back({v,(int)v.size(),w});};
 for(int mode=0;mode<4;mode++)add(-1,mode);
 for(int i=0;i<(int)s.size();i++){if(!(s[i]&ALL)||i&&s[i]==s[i-1])continue;add(i,0);if(cs.size()>=16)break;}
 for(int i=0;i<(int)cs.size();i++)for(int j=0;j<i;j++){auto&a=cs[i];auto&b=cs[j];int h=0,w=0;auto x=a.v.begin(),y=b.v.begin();while(x!=a.v.end()&&y!=b.v.end()){if(*x==*y){++h;w+=s[*x]>>P;++x;++y;}else if(*x<*y)++x;else ++y;}int twice=a.n*(a.w-w)+b.n*(b.w-w)+(max(a.n,b.n)+h)*w;if(twice/2<=rem)return true;}return false;
}
// Independent row selections; choose one or two B colors separately for each
// initial B color, after A palettes are known. Integer expectation denominator D^2.
bool independentB(const State&s,int rem){array<int,P>size{};for(int x:s)for(int j=0;j<P;j++)size[j]+=x>>j&1;long long D=1;for(int x:size){assert(x>0);D*=x;}using I=__int128;I DD=I(D)*D,total=0;array<long long,1<<P>num;num.fill(-1);auto prob=[&](int mask){long long&v=num[mask];if(v>=0)return v;long long z=1;for(int j=0;j<P;j++)z*=size[j]-((mask>>j)&1);return v=D-z;};for(int c:s){int w=c>>P,m=c&ALL;if(!w||!m)continue;I one=I(P-pc(m)+1)*prob(m)*D;if(one<=DD){total+=w*one;continue;}I pair=0;for(int d:s){int n=d&ALL;if(!n||!(m&~n)||!(n&~m))continue;long long neither=1;for(int j=0;j<P;j++)neither*=size[j]-((m>>j)&1)-((n>>j)&1);I both=I(prob(m))+prob(n)-D+neither;assert(both>=0);I z=I(P-pc(m|n)+1)*both*D;pair=max(pair,z);}total+=w*min(one,DD+pair);if(total>=I(rem+1)*DD)return false;}return total<I(rem+1)*DD;}
bool win(const State&s,int rem){++calls;if(repair(s,rem)<=rem){++fin;return true;}if(!rem)return false;if(uniform(s,rem)){++ufin;return true;}if(freezeFree(s,rem)||freeze(s,rem,1)){++ff;return true;}string k=key(s);auto it=memo.find(k);if(it!=memo.end()){if(rem>=it->second.win){++hits;return true;}if(rem<=it->second.lose){++hits;return false;}}if(rem>=8&&(independentB(s,rem)||twoCover(s,rem)||freeze(s,rem,2))){++ff2;return true;}vector<pair<int,int>>choices;for(int i=0;i<P;i++){bool same=false;for(int j=0;j<i;j++){bool eq=true;for(int x:s)if(((x>>i)^(x>>j))&1){eq=false;break;}if(eq){same=true;break;}}if(same)continue;int sz=0;for(int x:s)sz+=(x>>i)&1;choices.emplace_back(sz,i);}sort(choices.begin(),choices.end());for(auto[size,v]:choices){bool all=true;int bit=1<<v;for(int i=(int)s.size()-1;i>=-1;i--){if(i>=0&&((s[i]&bit)||(i+1<(int)s.size()&&s[i]==s[i+1])))continue;State t=s;if(i<0)t.push_back(bit);else t[i]|=bit;sort(t.begin(),t.end());if(!win(t,rem-1)){all=false;break;}}if(all){auto&b=memo[k];b.win=min(b.win,rem);return true;}}auto&b=memo[k];b.lose=max(b.lose,rem);return false;}
int budget,part_first=1,part_last=1000000000;long long part_index=0,initial_count,losses,partitions,analytic,peakmemo;vector<int>bw;
void check_initial(const State&s0){State s=s0;sort(s.begin(),s.end());++initial_count;if(!win(s,budget-P-q)){++losses;if(losses<=4){cerr<<"loss q="<<q<<" state";for(int x:s)cerr<<' '<<(x&ALL)<<':'<<(x>>P);cerr<<'\n';}}}
void apart(int rem,int lo,int used,State&s){if(!rem){check_initial(s);return;}for(int x=lo;x<=rem;x++){int mask=((1<<x)-1)<<used;s.push_back(mask);apart(rem-x,x,used+x,s);s.pop_back();}}
void shared(int i,int rem,int lo,int used,State&s){if(i==(int)bw.size()){apart(rem,1,used,s);return;}if(i==0||bw[i]!=bw[i-1])lo=0;for(int x=lo;x<=rem;x++){int mask=((1<<x)-1)<<used;s.push_back((bw[i]<<P)|mask);shared(i+1,rem-x,x,used+x,s);s.pop_back();}}
void bpart(int n,int cap){if(!n){++part_index;if(part_index<part_first||part_index>part_last)return;++partitions;long long startn=initial_count,startloss=losses,startcalls=calls;set_strategies(bw);bool imm=q+strategies[0].bound<=budget;if(imm){++analytic;}else{memo.clear();State s;shared(0,P,0,0,s);peakmemo=max(peakmemo,(long long)memo.size());}cerr<<"PART "<<q<<' '<<part_index<<' '<<imm<<' '<<initial_count-startn<<' '<<losses-startloss<<' '<<calls-startcalls<<'\n';return;}for(int x=min(n,cap);x>=1;x--){bw.push_back(x);bpart(n-x,x);bw.pop_back();}}
int main(int argc,char**argv){precompute();int first=argc>1?stoi(argv[1]):10,last=argc>2?stoi(argv[2]):20;assert(10<=first&&first<=last&&last<=20);int lower[]={65,69,72,76,80,83,87,91,95,99,103};if(argc>3)part_first=stoi(argv[3]);if(argc>4)part_last=stoi(argv[4]);assert(1<=part_first&&part_first<=part_last);long long total_losses=0;for(q=first;q<=last;q++){budget=lower[q-10]-1;initial_count=losses=partitions=analytic=peakmemo=calls=hits=fin=ufin=ff=ff2=0;part_index=0;bpart(q,q);cout<<q<<' '<<budget<<' '<<part_first<<' '<<min<long long>(part_last,part_index)<<' '<<partitions<<' '<<analytic<<' '<<initial_count<<' '<<losses<<' '<<calls<<' '<<peakmemo<<' '<<hits<<' '<<fin<<' '<<ufin<<' '<<ff<<' '<<ff2<<endl;total_losses+=losses;}return total_losses!=0;}
