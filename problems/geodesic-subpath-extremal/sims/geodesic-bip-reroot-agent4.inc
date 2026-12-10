 // Degree-specific root caps are upper bounds for every noncanonical contender.
 vector<I> olddeg[2],newdeg[2],mindegroot[2]; bool degreechanged=false;
 void initdegrees(){olddeg[0].assign(q+1,I(1)<<100);olddeg[1].assign(p+1,I(1)<<100);olddeg[0][0]=olddeg[1][0]=0;mindegroot[0].assign(q+1,1);mindegroot[1].assign(p+1,1);}
 I degupper(int h,int lo,int hi) const {I z=0;hi=min(hi,int(olddeg[h].size())-1);for(int d=max(1,lo);d<=hi;d++)z=max(z,olddeg[h][d]);return z;}
 vector<char> sumsallowed(int h,int a,int b)const{
   vector<char> z(a*b+1),t(z.size());z[0]=1;for(int k=0;k<a;k++){fill(t.begin(),t.end(),0);for(int d=0;d<=b;d++)if(degupper(h,1+d,1+d))for(int s=0;s<=k*b;s++)if(z[s])t[s+d]=1;z.swap(t);}return z;
 }
 void recorddegree(int h,int a,I r){newdeg[h][a]=max(newdeg[h][a],r);}
 // Every vertex has a permitted degree and the two degree sums coincide.
 // Exact max-plus convolution bounds the total endpoint counts of all other vertices.
 void handshake(){const I neg=-(I(1)<<100);int edgecap=p*q;I target=2*K-n;
   for(;;){vector<vector<I>> D[2];for(int h=0;h<2;h++){int count=h?q:p;D[h].assign(count+1,vector<I>(edgecap+1,neg));D[h][0][0]=0;
     for(int k=0;k<count;k++)for(int e=0;e<=edgecap;e++)if(D[h][k][e]!=neg)for(int a=1;a<(int)olddeg[h].size()&&e+a<=edgecap;a++)if(olddeg[h][a])D[h][k+1][e+a]=max(D[h][k+1][e+a],D[h][k][e]+olddeg[h][a]);}
   bool changed=false;for(int h=0;h<2;h++){int count=h?q:p,other=h?p:q;for(int a=1;a<(int)olddeg[h].size();a++)if(olddeg[h][a]){I best=neg;for(int e=a;e<=edgecap;e++)if(D[h][count-1][e-a]!=neg&&D[1-h][other][e]!=neg)best=max(best,D[h][count-1][e-a]+D[1-h][other][e]);I need=best==neg?olddeg[h][a]+1:max<I>(1,target-best);if(need>olddeg[h][a]){olddeg[h][a]=0;changed=degreechanged=true;}else if(need>mindegroot[h][a]){mindegroot[h][a]=need;degreechanged=true;}}}if(!changed)break;}
 }
 static int pc(unsigned long long x){return __builtin_popcountll(x);}
 I stableprofile(int c,const MH&H,int u,I d0,I d1,bool feedback){
   int own=c?q:p,opp=c?p:q;auto N=H.adj[u];int a=pc(N);unsigned long long B=0;for(auto t=N;t;t&=t-1)B|=H.adj[__builtin_ctzll(t)];B&=~(1ULL<<u);int b=pc(B);if(!a||!b)return 0;
   int i=c?a:1,j=c?1:a;auto&L1=dp[id(i,j,1-c,a)];if(L1.forms.empty())return 0;
   auto&L2=dp[id(i+(c?0:b),j+(c?b:0),c,b)];if(L2.forms.empty())return 0;
   auto [rows,cols]=fails(i,j,1-c,a,b,d0,d1,feedback);bool inc=cut[id(i,j,1-c,a)][b];
   vector<unsigned long long> C;int S=0,Q=0,W=0,low=a,lq=a*(a+1);for(auto t=B;t;t&=t-1){auto z=H.adj[__builtin_ctzll(t)]&N;int d=pc(z);assert(d>0);S+=d;int w=d*(a+1-d);Q+=w;low=min(low,d);lq=min(lq,w);for(auto v:C)if(!(v&z))W+=pc(v)*d;C.push_back(z);}
   if(inc&&S==a*b)return 0;if(cols&&!W)return 0;
   if(rows){bool ok=false;for(auto t=N;t;t&=t-1){int z=__builtin_ctzll(t);for(auto s=t&(t-1);s;s&=s-1){int w=__builtin_ctzll(s);if(!(H.adj[z]&H.adj[w]&B))ok=true;}}if(!ok)return 0;}
   auto tail=[&](I s,I l){I v=0;for(auto [A,E]:L2.forms)v=max(v,A*s+E*(s-l));return v;};I R=min(1+L1.full,1+a+tail(S,low));I J=1+a+c2(a)+tail(Q,lq)+W*PT.P[opp-a][own-1-b];if(J<K-M[own-1][opp])return 0;return R;
 }
 bool canonicalwhole(const MH&H){
   int m=H.adj.size();vector<unsigned long long> C;for(int u=0;u<m;u++){bool seen=false;for(auto g:C)if(H.adj[__builtin_ctzll(g)]==H.adj[u]){seen=true;break;}if(!seen){unsigned long long g=0;for(int z=u;z<m;z++)if(H.adj[z]==H.adj[u])g|=1ULL<<z;C.push_back(g);}}
   int k=C.size();vector<vector<int>> edges(k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(H.adj[__builtin_ctzll(C[i])]&C[j])edges[i].push_back(j);int start=-1;for(int i=0;i<k;i++){if(edges[i].size()>2)return false;if(edges[i].size()==1)start=i;}if(start<0)return false;W w;int prev=-1,u=start;while(u>=0){w.push_back(pc(C[u]));int next=-1;for(int z:edges[u])if(z!=prev)next=z;prev=u;u=next;if((int)w.size()>k)return false;}if((int)w.size()!=k)return false;auto c=canon(n);if(w==c)return true;reverse(w.begin(),w.end());return w==c;
 }
 // All known geodesics of length <= lower bound for an outside detour survive.
 bool otherroots(const MH&H,int h,int i,int j,I cap,I d0,I d1,bool feedback){
   int m=H.adj.size(),k=H.depth.back(),base=m-H.a,root=h^(k&1);I sum=0;bool full=m==n;
   vector<I> upper(m);
   for(int u=0;u<m;u++){int c=root^(H.depth[u]&1),lo=pc(H.adj[u]);int hi=lo+(u>=base?(c?p-i:q-j):0);upper[u]=degupper(c,lo,hi);if(feedback)upper[u]=min(upper[u],c?d1:d0);if(!upper[u])return false;if(u==0)upper[u]=min(upper[u],cap);
     // Exact radius two: no unseen neighbor of any neighbor.
     if(!full&&H.depth[u]<=k-2){I r=stableprofile(c,H,u,d0,d1,feedback);if(!r)return false;upper[u]=min(upper[u],r);if(upper[u]<mindegroot[c][lo])return false;}
   }
   if(feedback){I total=(p-i)*d0+(q-j)*d1;for(auto u:upper)total+=u;if(total<2*K-n)return false;}
   for(int u=0;u<m;u++){vector<int>d(m,-1),que(m);vector<I> f(m);int head=0,tail=0;que[tail++]=u;d[u]=0;f[u]=1;I R=n-m;
     while(head<tail){int z=que[head++];for(auto t=H.adj[z];t;t&=t-1){int w=__builtin_ctzll(t);if(d[w]<0){d[w]=d[z]+1;que[tail++]=w;}if(d[w]==d[z]+1)f[w]+=f[z];}}
     assert(tail==m);for(int z=0;z<m;z++)R+=(full||d[z]<=2*(k+1)-H.depth[u]-H.depth[z])?f[z]:I(1);if(R>upper[u])return false;sum+=R;
   }
   if(full){I g=(sum+n)/2;assert((sum+n)%2==0);if(g<K||(special&&g==K&&canonicalwhole(H)))return false;}
   return true;
 }
