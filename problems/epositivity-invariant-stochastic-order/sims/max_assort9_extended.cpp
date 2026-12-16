#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using ll=long long; using I=__int128_t;
int N;ll P,Q;int loDeg,hiDeg;vector<int>d,c;
ll nodes=0,prune=0,hist=0,parity=0,pass=0,jtNodes=0,feasible=0;
ll bestNum=1,bestDen=0;
int mincut(int b,int A,int L){int B=N-b,z=max({1,A-b*(b-1),L-A-B*(B-1),2*b-A,2*B-L+A});return z+((z^A)&1);}
int mincutPartial(int b,int A,int minRest,int maxRest){int B=N-b,z=max({1,A-b*(b-1),minRest-B*(B-1),2*b-A,2*B-maxRest});return z+((z^A)&1);}
int upperContribution[100][50][50];
bool prunePrefix(int remaining,int nextMin,ll L,ll S,ll T,ll lb){if(d.empty())return false;int span=hiDeg-d.back();ll lower=lb+span;if(remaining==0)lower=lb;
 for(int center=2*loDeg;center<=2*hiDeg;center++){ll upper=4*T-4*center*S+ll(center)*center*L;if(remaining>0){upper+=ll(remaining-1)*upperContribution[center][nextMin][hiDeg];upper+=ll(hiDeg)*(2*hiDeg-center)*(2*hiDeg-center);}if(I(4)*Q*lower>I(P)*upper)return true;}return false;}
void inspect(ll L,ll S,ll T){++hist;if((L&1)||L<2*(N-1))return;ll V=L*T-S*S;if(V==0)return;++parity;ll budget=I(P)*V/(I(Q)*L);int k=d.size();vector<int>A(k),lb(k),row(k),zlb(k-1);vector<vector<int>>x(k,vector<int>(k));int b=0,a=0;ll sum=0;for(int i=0;i<k;i++){A[i]=d[i]*c[i];lb[i]=mincut(c[i],A[i],L);b+=c[i];a+=A[i];if(i+1<k){zlb[i]=mincut(b,a,L);sum+=ll(zlb[i])*(d[i+1]-d[i])*(d[i+1]-d[i]);}}if(sum>budget)return;
 ll prefix=0;int num=0;for(int i=k-1;i>=0;--i){num+=c[i];prefix+=A[i];ll bound=ll(num)*(num-1);for(int h=0;h<i;++h)bound+=ll(c[h])*min(num,d[h]);if(prefix>bound)return;}
 ++pass;auto solve=[&](auto&&self,int i,int j,ll D)->void{++jtNodes;if(D>budget)return;if(i==k-1){if(row[i]<lb[i]||row[i]>A[i]||((row[i]^A[i])&1))return;
 if(k<=20)for(int mask=1;mask<(1<<(k-1));mask++){int n=0,s=0,z=0;for(int u=0;u<k;u++)if(mask>>u&1){n+=c[u];s+=A[u];}for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)if(((mask>>u)^(mask>>v))&1)z+=x[u][v];if(z<mincut(n,s,L))return;}
 ++feasible;ll num=D*L,den=V,g=gcd(num,den);num/=g;den/=g;if(bestDen==0||I(num)*bestDen<I(bestNum)*den){bestNum=num;bestDen=den;}
 cout<<"TABLE n="<<N<<" defect="<<num<<"/"<<den<<" D="<<D<<" L="<<L<<" V="<<V<<" d/c=";for(int u=0;u<k;u++)cout<<d[u]<<":"<<c[u]<<",";cout<<" x=";for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)if(x[u][v])cout<<u<<"-"<<v<<":"<<x[u][v]<<",";cout<<"\n";return;}
 if(j==k){if(row[i]<lb[i]||row[i]>A[i]||((row[i]^A[i])&1))return;self(self,i+1,i+2,D);return;}int cost=(d[i]-d[j])*(d[i]-d[j]);int cp=min({c[i]*c[j],A[i]-row[i],A[j]-row[j],int((budget-D)/cost)});int remcap=0;for(int z=j+1;z<k;z++)remcap+=min(c[i]*c[z],A[z]-row[z]);int start=max(0,lb[i]-row[i]-remcap);for(int q=start;q<=cp;q++){row[i]+=q;row[j]+=q;x[i][j]=q;self(self,i,j+1,D+q*cost);row[i]-=q;row[j]-=q;x[i][j]=0;}};solve(solve,0,1,0);}
void dfs(int nextMin,int remaining,ll L,ll S,ll T,ll lb){++nodes;if(prunePrefix(remaining,nextMin,L,S,T,lb)){++prune;return;}if(remaining==0){inspect(L,S,T);return;}for(int v=nextMin;v<=hiDeg;v++){int minq=1,maxq=remaining-1;if(v==hiDeg)minq=maxq=remaining;if(d.empty()&&v!=loDeg)break;ll newlb=lb;if(!d.empty()){int minRest=remaining*v+(hiDeg-v);int maxRest=(remaining-1)*hiDeg+v;int z=mincutPartial(N-remaining,L,minRest,maxRest);newlb+=ll(z)*(v-d.back())*(v-d.back());}for(int q=minq;q<=maxq;q++){d.push_back(v);c.push_back(q);dfs(v+1,remaining-q,L+ll(q)*v,S+ll(q)*v*v,T+ll(q)*v*v*v,newlb);d.pop_back();c.pop_back();}}}
int main(int argc,char**argv){N=atoi(argv[1]);P=atoll(argv[2]);Q=atoll(argv[3]);assert(N>=3&&N<=45&&P>0&&Q>0);int start=argc>4?atoi(argv[4]):1,end=argc>5?atoi(argv[5]):N-2;for(int center=0;center<2*N;center++)for(int a=1;a<N;a++)for(int b=a;b<N;b++){int m=0;for(int v=a;v<=b;v++)m=max(m,v*(2*v-center)*(2*v-center));upperContribution[center][a][b]=m;}for(loDeg=start;loDeg<=end;loDeg++)for(hiDeg=loDeg+1;hiDeg<N;hiDeg++)dfs(loDeg,N,0,0,0,0);cout<<"SUMMARY n="<<N<<" tested="<<P<<"/"<<Q<<" best="<<bestNum<<"/"<<bestDen<<" nodes="<<nodes<<" pruned="<<prune<<" hist="<<hist<<" parity="<<parity<<" pass="<<pass<<" joint="<<jtNodes<<" feasible="<<feasible<<"\n";}
