// Cheap, rigorous half-square root capacity without enumerating support types.
// A pair of edges is jointly coverable iff the union of their endpoints is a clique.
struct RootCap {
 int r,s,ne=0,maxd=0,D; W full=0; const vector<U>&a;
 U closed[MAXR]{},far[MAXR][MAXR+1]{}; W inc[MAXR]{},em[MAXR][MAXR]{},co[MAXR*(MAXR-1)/2]{};
 int eu[MAXR*(MAXR-1)/2]{},ev[MAXR*(MAXR-1)/2]{},ord[MAXR*(MAXR-1)/2]{},dist[MAXR][MAXR]{};
 I row[MAXR]{},total=0; I rowM[MAXR]{},edgeM[MAXR*(MAXR-1)/2]{},extM[MAXR][MAXR]{}; bool marg=false; int edgeIndex[MAXR][MAXR]{}; I internalCoef[MAXR+1][32]{},endCoef[MAXR+1][32]{}; I weights[MAXR+1]{}; I denom=1; I score[MAXR+1][32]{};
 RootCap(const vector<U>&a_,int s_,int target_r=0,int D_=-1):r(a_.size()),s(s_),D(D_<0?r:D_),a(a_){
  if(!target_r)target_r=r;
  for(int k=0;k<=min(r,D+1);++k)denom=lcm(denom,choose(r,k));
  for(int k=0;k<=min(r,D+1);++k)weights[k]=choose(target_r,k)*(denom/choose(r,k));
  for(int k=1;k<=min(r,D+1);++k)for(int b=0;b<=s;++b){score[k][b]=k==1?1+b+I(b)*(b-1)/2:prod(k+1,b+2);}
  for(int u=0;u<r;++u){closed[u]=a[u]|1u<<u;for(int v=u+1;v<r;++v)if(a[u]>>v&1){W bit=W(1)<<ne;em[u][v]=em[v][u]=bit;edgeIndex[u][v]=edgeIndex[v][u]=ne;inc[u]|=bit;inc[v]|=bit;eu[ne]=u;ev[ne]=v;ord[ne]=ne;++ne;}}
  full=(W(1)<<ne)-1;
  for(int e=0;e<ne;++e)co[e]=edges(closed[eu[e]]&closed[ev[e]]);
  sort(ord,ord+ne,[&](int i,int j){int x=popW(co[i]),y=popW(co[j]);return x!=y?x<y:i<j;});
 }
 static I choose(int n,int k){if(k<0||k>n)return 0;I z=1;for(int i=1;i<=k;++i)z=z*(n-i+1)/i;return z;}
 static I prod(int k,int budget){if(budget<k)return 0;I z=1;for(int i=0;i<k;++i)z*=budget/k+(i<budget%k);return z;}
 W edges(U set)const{W z=full;for(U b=((1u<<r)-1)&~set;b;b&=b-1)z&=~inc[__builtin_ctz(b)];return z;}
 // Any set of pairwise non-co-coverable edges forces distinct columns.
 int lower(W f)const{int b=0;for(int j=0;j<ne&&f;++j){int e=ord[j];if(f>>e&1){++b;f&=~co[e];}}return b;}
 bool prepare(){if(lower(full)>s)return false;for(int u=0;u<r;++u){fill(dist[u],dist[u]+r,100);dist[u][u]=0;U layer=1u<<u,seen=layer;far[u][0]=(1u<<r)-1;int d=0;while(layer){U nx=0;for(U z=layer;z;z&=z-1)nx|=a[__builtin_ctz(z)];nx&=~seen;far[u][d+1]=((1u<<r)-1)&~seen;if(!nx)break;++d;for(U z=nx;z;z&=z-1)dist[u][__builtin_ctz(z)]=d;seen|=nx;layer=nx;}maxd=max(maxd,d);}return true;}
 void path(int u,int dest,int len,W mark,U rows,int start,W trace){if(u==dest){int b=s-lower(full&~mark);if(b<0)return;I z=score[len][b]*weights[len];total+=z;for(U q=rows;q;q&=q-1)row[__builtin_ctz(q)]+=z;
   if(marg&&b>0){I c=internalCoef[len][b]*weights[len],e=endCoef[len][b]*weights[len];for(W f=trace;f;f&=f-1)edgeM[ctzW(f)]+=c;extM[start][dest]+=e;extM[dest][start]+=e;}return;}
  for(U q=a[u];q;q&=q-1){int v=__builtin_ctz(q);if(dist[v][dest]+1==dist[u][dest])path(v,dest,len,mark|co[edgeIndex[u][v]],rows|(1u<<v),start,trace|em[u][v]);}
 }
 I marginal_bound(){vector<pair<I,W>> vals;vals.reserve(128);vals.push_back({s*denom,0});
  for(U t=1;t<(1u<<r);++t){bool clique=true;for(U b=t;b;b&=b-1)if(t&~closed[__builtin_ctz(b)]){clique=false;break;}if(!clique)continue;
   I M=s*denom;W e=0;for(U b=t;b;b&=b-1){int u=__builtin_ctz(b);M+=rowM[u];for(U c=b&(b-1);c;c&=c-1){int v=__builtin_ctz(c);M+=edgeM[edgeIndex[u][v]];e|=em[u][v];}
    for(int v=0;v<r;++v)if(extM[u][v]&&!(t&~far[v][dist[u][v]]))M+=extM[u][v];}
   vals.push_back({M,e});
  }
  sort(vals.begin(),vals.end(),greater<pair<I,W>>());I m=vals[0].first,penalty=0;W have=0;for(size_t i=0;i<vals.size();){I v=vals[i].first;while(i<vals.size()&&vals[i].first==v){have|=vals[i].second;++i;}if(i<vals.size())penalty+=(v-vals[i].first)*lower(full&~have);else assert((full&~have)==0);}
  return r*weights[1]+m-(penalty+s-1)/s;
 }
 bool evaluate(I K=0,I gap=0,int exactD=-1,bool marginal=false){marg=marginal;if(marg)for(int k=1;k<=min(r,D+1);++k)for(int b=1;b<=s;++b)for(int j=0;j<s;++j){if(k==1)endCoef[k][b]+=1+min(j,b-1);else{internalCoef[k][b]+=prod(k,2+min(j,b-1));endCoef[k][b]+=prod(k,1+min(j,b-1));}}if(!prepare())return false;if(exactD>=0&&maxd!=exactD)return false;total=s*denom;
  for(int u=0;u<r;++u){int b=s-lower(full&~edges(closed[u]));assert(b>=0);I z=score[1][b]*weights[1];total+=z;row[u]+=z;if(marg&&b>0)rowM[u]+=endCoef[1][b]*weights[1];
   for(int v=u+1;v<r;++v){int d=dist[u][v];if(d>=100||d+1>min(r,D+1))continue;W mark=edges(closed[u]&far[v][d])|edges(closed[v]&far[u][d]);path(u,v,d+1,mark,1u<<u,u,0);}
  }
  if(total<K*denom)return false;for(int u=0;u<r;++u)if(row[u]<gap*denom)return false;if(marg&&marginal_bound()<K*denom)return false;return true;
 }
};
