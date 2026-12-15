// Sink-reachable push-relabel, then exact reverse-topological preflow recovery.
// Forward order: source, groups, increasing singleton stars, decreasing images, sink.
int fastRun(int ns,int ni,int gs){
 const int N=head.size();vector<int>ex(N),h(N),cur(N),cnt(N+1),queue(N+1);vector<unsigned char>inq(N);int l=0,qend=0,limit=N-1;long long work=0,pushes=0,relabels=0;int globals=0;
 for(int k=head[S];k>=0;k=a[k].next){assert(!(k&1));int z=a[k].c;if(z){a[k].c=0;a[k^1].c+=z;ex[a[k].v]+=z;}}
 auto enqueue=[&](int v){if(v==S||v==T||!ex[v]||h[v]>limit||inq[v])return;inq[v]=1;queue[qend]=v;qend=(qend+1)%(N+1);assert(qend!=l);};
 auto global=[&](){fill(h.begin(),h.end(),N);fill(cnt.begin(),cnt.end(),0);fill(inq.begin(),inq.end(),0);limit=N-1;l=qend=0;int bl=0,bh=1;Q[0]=T;h[T]=0;cnt[0]=1;while(bl<bh){int u=Q[bl++];for(int k=head[u];k>=0;k=a[k].next){int v=a[k].v;if(v==S||h[v]!=N||!a[k^1].c)continue;h[v]=h[u]+1;cnt[h[v]]++;Q[bh++]=v;}}cur=head;for(int v=0;v<N;v++)enqueue(v);work=0;globals++;};
 global();while(l!=qend){int u=queue[l];l=(l+1)%(N+1);inq[u]=0;if(h[u]>limit)continue;while(ex[u]&&h[u]<=limit){int &k=cur[u];for(;k>=0;k=a[k].next){work++;int v=a[k].v;if(a[k].c&&v!=S&&h[v]<=limit&&h[u]==h[v]+1)break;}
  if(k>=0){int v=a[k].v,z=min(ex[u],a[k].c);a[k].c-=z;a[k^1].c+=z;ex[u]-=z;ex[v]+=z;enqueue(v);pushes++;}
  else{int old=h[u],mn=N;for(int j=head[u];j>=0;j=a[j].next){work++;int v=a[j].v;if(a[j].c&&v!=S&&h[v]<=limit)mn=min(mn,h[v]);}int nh=mn==N?N:mn+1;assert(nh>old);cnt[old]--;h[u]=nh;cur[u]=head[u];relabels++;if(nh<=limit)cnt[nh]++;if(old>0&&!cnt[old])limit=min(limit,old-1);}
  if(work>3LL*a.size()){global();break;}
 }}
 auto recover=[&](int u){for(int k=head[u];ex[u]&&k>=0;k=a[k].next)if((k&1)&&a[k].c){int z=min(ex[u],a[k].c);a[k].c-=z;a[k^1].c+=z;ex[u]-=z;ex[a[k].v]+=z;}assert(!ex[u]);};
 for(int i=ns;i<ns+ni;i++)recover(i);for(int i=ns-1;i>=0;i--)recover(i);for(int i=gs;i<S;i++)recover(i);assert(!bfs());int extra=ex[T];cerr<<"  push-relabel extra "<<extra<<" pushes "<<pushes<<" relabels "<<relabels<<" global "<<globals<<" returned "<<ex[S]<<"\n";return extra;
}
