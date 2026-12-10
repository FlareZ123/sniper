 I thirdcap(int h,int a,int b,int i,int j,int S,int low,bool rr,bool cc,I oldI,I oldR,I gap,I d0,I d1,bool feedback){
  if(!THIRD||!THIRD->supported(a,b))return oldR;
  int ni=i+(h?0:b),nj=j+(h?b:0);if(ni==p&&nj==q)return oldR;
  int own=h?q:p,opp=h?p:q;I ans=0;
  for(int k=1;k<=opp-a;k++){auto &L3=dp[id(ni+(h?k:0),nj+(h?0:k),1-h,k)];if(L3.forms.empty())continue;auto [rows,cols]=fails(ni,nj,h,b,k,d0,d1,feedback);bool inc=cut[id(ni,nj,h,b)][k];if((rows||cols||inc)&&b==1)continue;if(cols&&k==1)continue;
   int hi=k*S;if(rows&&cols)hi=min(hi,S+(k-2)*(S-low));else if(rows)hi=min(hi,k*(S-low));else if(cols)hi=min(hi,(k-1)*S);else if(inc)hi-=low;
   if(hi<k*low)continue;
   auto rb=[&](int s){int t=s-max(low,s-(k-1)*S);if(rows&&cols)t=min(t,(k-1)*(S-low));else if(rows)t=min(t,(k-1)*(S-low));else if(cols)t=min(t,(k-2)*S+(S-low));else if(inc)t=min(t,(k-1)*S);I z=0;for(auto [c,d]:L3.forms)z=max(z,c*s+d*t);return min(oldR,1+a+S+z);};
   I cap=rb(hi);if(cap<=ans||cap+oldI<gap)continue;
   if(k>8){ans=max(ans,cap);continue;}
   auto &v=THIRD->bound(own,opp,a,b,k,{S,low,rr,cc});
   for(int s=hi;s>=k*low;s--){I r=rb(s);if(r<=ans||r+oldI<gap)break;if(r+min(oldI,v[k*S-s])>=gap){ans=max(ans,r);break;}}
  }return ans;
 }
