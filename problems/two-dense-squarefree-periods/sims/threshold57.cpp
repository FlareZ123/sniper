#include <bits/stdc++.h>
using namespace std; using ll=long long;
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):50000; vector<int> spf(4*N+1);for(int i=2;i<(int)spf.size();i++)if(!spf[i]){spf[i]=i;if((ll)i*i<(int)spf.size())for(int j=i*i;j<(int)spf.size();j+=i)if(!spf[j])spf[j]=i;}
 vector<int> fails(4); double best=0;int bu=0,bt=0;ll scanned=0;
 for(int u=3;u<=N;u+=2){vector<int> id(u,-1);int h=0;for(int a=1;a<u;a++)if(id[a]<0&&gcd(a,u)==1){int b=a;do{id[b]=h;b=2*b%u;}while(b!=a);h++;}if(h==1)continue;
 // Exact threshold from monotone Horn closure with edges introduced in increasing n.
 // Each relation is A=B AND C, gives three implications. Incrementally propagate
 // when its threshold is reached, keeping per-variable adjacency only for introduced edges.
 struct E{int a,b,c;}; vector<E> es; vector<vector<int>> inc(h);vector<char> on(h);queue<int> q;int cnt=1;on[0]=1;int t=1;
 auto set=[&](int a){if(!on[a]){on[a]=1;q.push(a);cnt++;}};
 auto prop=[&](E const&e){if(on[e.a]){set(e.b);set(e.c);}else if(on[e.b]&&on[e.c])set(e.a);};
 for(int n=3;n<=4*u;n+=2){if(spf[n]==n||id[n%u]<0)continue;int p=spf[n];E e{id[n%u],id[p%u],id[(n/p)%u]};assert(e.a>=0&&e.b>=0&&e.c>=0);int j=es.size();es.push_back(e);inc[e.a].push_back(j);inc[e.b].push_back(j);inc[e.c].push_back(j);prop(e);while(!q.empty()){int a=q.front();q.pop();for(int k:inc[a])prop(es[k]);}scanned++;if(cnt==h){t=n;break;}t=4*u+1;}
 if(cnt!=h){cout<<"FAIL4 "<<u<<" "<<h<<" "<<cnt<<endl;}
 for(int k=1;k<=3;k++)fails[k]+=t>k*u;
 if(t>2*u)cout<<"GT2 "<<u<<" "<<h<<" "<<t<<endl;
 if((ll)t*bu>(ll)bt*u||!bu){best=(double)t/u;bu=u;bt=t;cout<<"RECORD "<<u<<" "<<h<<" "<<t<<" "<<setprecision(12)<<best<<endl;}
 }
 cerr<<"N "<<N<<" fails1 "<<fails[1]<<" fails2 "<<fails[2]<<" fails3 "<<fails[3]<<" scanned "<<scanned<<" record "<<bu<<" "<<bt<<endl;
}
