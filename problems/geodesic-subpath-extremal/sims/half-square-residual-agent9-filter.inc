 // Same greedy product at all budgets 0,...,limit, in one sweep.
 vector<I> fillseries(vector<int> a,const vector<int>&up,int limit,int skip){
  vector<I> ans;ans.reserve(limit+1);
  for(int b=0;b<=limit;b++){
   I p=1;for(int i=0;i<(int)a.size();i++)if(i!=skip)p*=a[i];ans.push_back(p);
   int z=-1;for(int i=0;i<(int)a.size();i++)if(i!=skip&&a[i]<up[i]&&(z<0||a[i]<a[z]))z=i;
   if(z<0){ans.resize(limit+1,p);break;}
   a[z]++;
  }
  return ans;
 }
 struct Bounds{vector<int>a,up;int b;};
 bool filter(E f,int rem,vector<char>&allow){
  E allA=0;for(int t=0;t<nt;t++)if(allow[t])allA|=H.types[t].edges;if((f&~allA)||cover(f)>rem)return false;
  I sum=s,rows[MAX]{},base=s-rem;vector<Bounds> bs;bs.reserve(H.tr.size());
  // First compute the same total and row caps, before expensive marginal calculations.
  for(auto&tr:H.tr){
   int k=tr.p.size(),z=tr.types.size();vector<int>a(z),up(z);vector<E>cov(z);E marked=0;
   for(int i=0;i<z;i++){a[i]=(k>1&&i>=k-1)?1:0;for(int t:tr.types[i]){a[i]+=count[t];if(allow[t])cov[i]|=H.types[t].edges;}marked|=cov[i];}
   int b=rem-cover(f&~marked);
   for(int i=0;i<z;i++){bool avail=false;for(int t:tr.types[i])if(allow[t]){avail=true;break;}up[i]=a[i]+(avail?min(b,rem-cover(f&~cov[i])):0);}
   if(k==1){int d=up[0];I v=1+d+c2(d);sum+=v;rows[tr.p[0]]+=v;base+=1+a[0]+c2(a[0]);}
   else{I v=fillprod(a,up,b);sum+=v;for(int u:tr.p)rows[u]+=v;base+=fillprod(a,a,0);}
   bs.push_back({move(a),move(up),b});
  }
  if(sum<K0)return false;for(int u=0;u<r;u++)if(rows[u]<gap)return false;
  vector<I>old(nt,1),future(nt,1),avg(nt,rem);
  for(size_t zt=0;zt<H.tr.size();zt++){
   auto&tr=H.tr[zt];auto&bd=bs[zt];auto&a=bd.a;auto&up=bd.up;int b=bd.b,k=tr.p.size(),z=tr.types.size();
   if(k==1){int d=up[0];I av=0;for(int j=0;j<rem;j++)av+=1+a[0]+min(j,max(0,up[0]-a[0]-1));for(int t:tr.types[0]){old[t]+=d;if(allow[t]&&up[0]>a[0]){future[t]+=d;avg[t]+=av;}}}
   else for(int i=0;i<z;i++){
    auto vs=fillseries(a,up,b,i);I ex=vs[b],fu=b>0&&up[i]>a[i]?vs[b-1]:0,av=0;
    if(fu){int end=min(rem,b);for(int j=0;j<end;j++)av+=vs[j];if(rem>end)av+=I(rem-end)*vs[b-1];}
    for(int t:tr.types[i]){old[t]+=ex;if(allow[t]){future[t]+=fu;avg[t]+=av;}}
   }
  }
  for(int t=0;t<nt;t++){if(count[t]&&old[t]<gap)return false;if(allow[t]&&future[t]<gap)allow[t]=0;}
  allA=0;vector<int>ord;for(int t=0;t<nt;t++)if(allow[t]){allA|=H.types[t].edges;ord.push_back(t);}if((f&~allA)||(rem&&ord.empty()))return false;if(!rem)return true;
  sort(ord.begin(),ord.end(),[&](int i,int j){return avg[i]>avg[j];});I top=avg[ord[0]],pen=0;E cov=0;for(int i=0;i<(int)ord.size();){int j=i;while(j<(int)ord.size()&&avg[ord[j]]==avg[ord[i]]){cov|=H.types[ord[j]].edges;j++;}if(j<(int)ord.size())pen+=(avg[ord[i]]-avg[ord[j]])*cover(f&~cov);i=j;}
  return base+top-(pen+rem-1)/rem>=K0;
 }
