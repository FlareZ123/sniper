struct EdgeI{int v,next; int c;};
struct LayerFlow{
 vector<int> dist,curPath;
 vector<pair<int,int>> journal;
 void labels(){dist.assign(head.size(),-1);int l=0,h=1;Q[0]=T;dist[T]=0;while(l<h){int u=Q[l++];for(int k=head[u];k>=0;k=a[k].next){int v=a[k].v;if(v==S||dist[v]>=0||!a[k^1].c)continue;dist[v]=dist[u]+1;Q[h++]=v;}}curPath=head;}
 void change(int k,int dc){journal.push_back({k,a[k].c});a[k].c+=dc;assert(a[k].c>=0);}
 bool augmentLayer(int u){if(u==T)return true;if(dist[u]<0)return false;for(int &k=curPath[u];k>=0;k=a[k].next){int v=a[k].v;if(a[k].c&&dist[v]==dist[u]-1&&augmentLayer(v)){change(k,-1);change(k^1,1);return true;}}return false;}
 int augmentAmount(int u,int cap){if(u==T)return cap;if(dist[u]<0)return 0;int z=0;for(int &k=curPath[u];k>=0&&z<cap;k=a[k].next){int v=a[k].v;if(a[k].c&&dist[v]==dist[u]-1){int h=augmentAmount(v,min(cap-z,a[k].c));if(h){change(k,-h);change(k^1,h);z+=h;if(z==cap)break;}}}return z;}
 void rollback(){for(auto p=journal.rbegin();p!=journal.rend();p++)a[p->first].c=p->second;}
 int S,T;vector<EdgeI>a;vector<int>head,level,Q;
 LayerFlow(int N,int s,int t):S(s),T(t),head(N,-1),level(N),Q(N){}
 int add(int u,int v,int c){int k=a.size();a.push_back({v,head[u],c});head[u]=k;a.push_back({u,head[v],0});head[v]=k+1;return k;}
 bool bfs(){fill(level.begin(),level.end(),-1);int l=0,h=1;Q[0]=S;level[S]=0;while(l<h){int u=Q[l++];for(int k=head[u];k>=0;k=a[k].next)if(a[k].c&&level[a[k].v]<0){level[a[k].v]=level[u]+1;Q[h++]=a[k].v;}}return level[T]>=0;}
 int run(int ns,int ni,int gs){
 const int N=head.size();vector<int>ex(N);vector<int>h(N),cur(N),cnt(N+1),queue(N+1);vector<unsigned char>inq(N);int l=0,qend=0,limit=N-1;long long work=0;
 for(int k=head[S];k>=0;k=a[k].next){assert(!(k&1));int z=a[k].c;if(z){a[k].c=0;a[k^1].c+=z;ex[a[k].v]+=z;}}
 auto enqueue=[&](int v){if(v==S||v==T||!ex[v]||h[v]>limit||inq[v])return;inq[v]=1;queue[qend]=v;qend=(qend+1)%(N+1);assert(qend!=l);};
 auto global=[&](){fill(h.begin(),h.end(),N);fill(cnt.begin(),cnt.end(),0);fill(inq.begin(),inq.end(),0);limit=N-1;l=qend=0;int bl=0,bh=1;Q[0]=T;h[T]=0;cnt[0]=1;while(bl<bh){int u=Q[bl++];for(int k=head[u];k>=0;k=a[k].next){int v=a[k].v;if(v==S||h[v]!=N||!a[k^1].c)continue;h[v]=h[u]+1;cnt[h[v]]++;Q[bh++]=v;}}cur=head;for(int v=0;v<N;v++)enqueue(v);work=0;};
 global();while(l!=qend){int u=queue[l];l=(l+1)%(N+1);inq[u]=0;if(h[u]>limit)continue;while(ex[u]&&h[u]<=limit){int &k=cur[u];for(;k>=0;k=a[k].next){work++;int v=a[k].v;if(a[k].c&&v!=S&&h[v]<=limit&&h[u]==h[v]+1)break;}
 if(k>=0){int v=a[k].v;int z=min(ex[u],a[k].c);a[k].c-=z;a[k^1].c+=z;ex[u]-=z;ex[v]+=z;enqueue(v);}
 else{int old=h[u],mn=N;for(int j=head[u];j>=0;j=a[j].next){work++;int v=a[j].v;if(a[j].c&&v!=S&&h[v]<=limit)mn=min(mn,h[v]);}int nh=mn==N?N:mn+1;assert(nh>old);cnt[old]--;h[u]=nh;cur[u]=head[u];if(nh<=limit)cnt[nh]++;if(old>0&&!cnt[old])limit=min(limit,old-1);}
 if(work>3LL*a.size()){global();break;}
 }}
 auto recover=[&](int u){for(int k=head[u];ex[u]&&k>=0;k=a[k].next)if((k&1)&&a[k].c){int z=min(ex[u],a[k].c);a[k].c-=z;a[k^1].c+=z;ex[u]-=z;ex[a[k].v]+=z;}assert(!ex[u]);};
 for(int i=ns;i<ns+ni;i++)recover(i);for(int i=ns-1;i>=0;i--)recover(i);for(int i=gs;i<S;i++)recover(i);
 // The accelerated preflow phase is only a warm start. A conventional
 // residual Dinic completion guarantees exact maxflow even if it stopped early.
 int extra=ex[T],fallback=0;
 vector<int>it;
 auto dfs=[&](auto&&self,int u,int cap)->int{if(u==T)return cap;int z=0;for(int &k=it[u];k>=0&&z<cap;k=a[k].next){int v=a[k].v;if(a[k].c&&level[v]==level[u]+1){int h=self(self,v,min(cap-z,a[k].c));a[k].c-=h;a[k^1].c+=h;z+=h;if(z==cap)break;}}if(!z)level[u]=-1;return z;};
 while(bfs()){it=head;int z;while((z=dfs(dfs,S,1000000000)))fallback+=z;}
 if(fallback)cerr<<"RESIDUAL COMPLETION "<<fallback<<"\n";
 return extra+fallback;
 }
};
