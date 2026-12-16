// Exact block-conditioned support. All choices of slopes/partitions are heuristic;
// the final integer majorant holds for every point of the fixed-total box.
 bool blockPass(const array<Pot,K/2>&P,const Range&R,const Vec&x0){
  static_assert(B>=7&&B<=9); constexpr Z NEG=-((Z)1<<110);
  int lo[K],hi[K],ss[K],lg[56]{}; sums(R.lo,lo);sums(R.hi,hi);sums(x0,ss);
  for(int n=2;n<56;n++)lg[n]=lg[n/2]+1;
  Z slope[K/2]{},lin[B]{},rm[K/2][6][56];
  for(int i=0;i<K/2;i++){
   auto&p=P[i];int s=ss[p.m];
   if(pc(p.m)>1&&p.l<p.h)slope[i]=s==p.l?(Z)p.f[s+1]-p.f[s]:s==p.h?(Z)p.f[s]-p.f[s-1]:((Z)p.f[s+1]-p.f[s-1])/2;
   for(int j=0;j<B;j++)if(p.m>>j&1)lin[j]+=slope[i];
   for(int s=p.l;s<=p.h;s++)rm[i][0][s]=(Z)p.f[s]-slope[i]*s;
   for(int k=1;(1<<k)<=p.h-p.l+1;k++)for(int s=p.l;s+(1<<k)-1<=p.h;s++)rm[i][k][s]=max(rm[i][k-1][s],rm[i][k-1][s+(1<<(k-1))]);
  }
  auto maximum=[&](int i,int l,int h)->Z{assert(P[i].l<=l&&l<=h&&h<=P[i].h);int k=lg[h-l+1];return max(rm[i][k][l],rm[i][k][h-(1<<k)+1]);};
  auto bounds=[&](int m,int g,int u,int v){int a=m&~g&ALL,b=ALL&~(m|g);return pair<int,int>{u+max(lo[a],S-v-hi[b]),u+min(hi[a],S-v-lo[b])};};
  vector<int> allowed;for(int g=1;g<K;g++)if(pc(g)<=3)allowed.push_back(g);
  vector<array<Z,K/2>> score(K);for(int g:allowed)for(int i=0;i<K/2;i++){
   int m=P[i].m;auto [l,h]=bounds(m,g,ss[m&g],ss[g]);score[g][i]=maximum(i,l,h);
  }
  array<int,3> chosen{},trial{};Z best=0;bool have=false;
  auto select=[&](auto&&self,int rem,int d)->void{
   if(d==3){if(rem)return;Z val=0;for(int i=0;i<K/2;i++){
     int m=P[i].m;Z z=((Z)1<<110);
     for(int g:trial)if(pc(m)!=1||(m&g))z=min(z,score[g][i]);
     val+=z;
    }if(!have||val<best){have=true;best=val;chosen=trial;}return;
   }
   if(!rem)return;int n=pc(rem);if(n<3-d||n>3*(3-d))return;
   int first=rem&-rem;for(int g=rem;g;g=(g-1)&rem)if((g&first)&&pc(g)<=3&&pc(rem^g)>=2-d&&pc(rem^g)<=3*(2-d)){trial[d]=g;self(self,rem^g,d+1);}
  };select(select,ALL,0);assert(have);
  vector<int> assignment[3];for(int i=0;i<K/2;i++){
   int m=P[i].m,j=-1;for(int k=0;k<3;k++)if(pc(m)!=1||(m&chosen[k]))if(j<0||score[chosen[k]][i]<score[chosen[j]][i])j=k;
   assert(j>=0);assignment[j].push_back(i);
  }
  Z dp[56],nd[56];fill(dp,dp+56,NEG);dp[0]=0;
  for(int k=0;k<3;k++){
   int g=chosen[k],outside=ALL^g;vector<int>ids;for(int i=0;i<B;i++)if(g>>i&1)ids.push_back(i);int q=ids.size();assert(q>=1&&q<=3);
   struct Item{int i,m,a,b;};vector<Item>items;for(int i:assignment[k]){
    int m=P[i].m,sub=0;for(int j=0;j<q;j++)if(m>>ids[j]&1)sub|=1<<j;
    items.push_back({i,sub,m&outside,outside&~m});
   }
   struct Cap{int m,a,b,c;};vector<Cap>checks;for(auto [m,c]:caps){int sub=0;for(int j=0;j<q;j++)if(m>>ids[j]&1)sub|=1<<j;checks.push_back({sub,m&outside,outside&~m,c});}
   Z table[56];fill(table,table+56,NEG);int y[3]{};int vl=max(lo[g],S-hi[outside]),vh=min(hi[g],S-lo[outside]);
   auto enumg=[&](auto&&self,int d,int v,Z linear)->void{
    if(d==q){if(v<vl||v>vh)return;int sum[8]{};for(int m=1;m<(1<<q);m++){int j=__builtin_ctz(m);sum[m]=sum[m^(1<<j)]+y[j];}
     for(auto C:checks)if(sum[C.m]+max(lo[C.a],S-v-hi[C.b])>C.c)return;
     Z obj=linear;for(auto it:items){int u=sum[it.m];int l=u+max(lo[it.a],S-v-hi[it.b]),h=u+min(hi[it.a],S-v-lo[it.b]);obj+=maximum(it.i,l,h);}table[v]=max(table[v],obj);return;
    }
    int rlo=0,rhi=0;for(int i=d+1;i<q;i++){rlo+=R.lo[ids[i]];rhi+=R.hi[ids[i]];}
    for(int x=max(R.lo[ids[d]],vl-v-rhi);x<=min(R.hi[ids[d]],vh-v-rlo);x++){y[d]=x;self(self,d+1,v+x,linear+lin[ids[d]]*x);}
   };enumg(enumg,0,0,0);
   fill(nd,nd+56,NEG);for(int i=0;i<=S;i++)if(dp[i]!=NEG)for(int j=vl;j<=vh&&i+j<=S;j++)if(table[j]!=NEG)nd[i+j]=max(nd[i+j],dp[i]+table[j]);copy(nd,nd+56,dp);
  }
  if(dp[S]==NEG||dp[S]+err<0){cnt.block++;return true;}return false;
 }
